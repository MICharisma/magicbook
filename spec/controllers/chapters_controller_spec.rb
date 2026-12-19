require 'rails_helper'

RSpec.describe ChaptersController, type: :controller do
  render_views

  let!(:scribe) do
    Mage.create!(role: :admin,
      email: 'chapter-turbo-scribe@example.com',
      password: 'password123',
      password_confirmation: 'password123',
      confirmed_at: Time.current
    )
  end
  let!(:book) { Fabricate(:book) }
  let!(:edition) { Edition.create!(major: 1, minor: 0, patch: 0, release: 1.day.ago) }
  let!(:edition_table_of_content) { TableOfContent.create!(book: book, edition: edition) }
  let!(:first_chapter) { Chapter.create!(title: 'First chapter') }
  let!(:first_chapter_table_of_content) { TableOfContent.create!(book: book, edition: edition, chapter: first_chapter) }
  let!(:second_chapter) { Chapter.create!(title: 'Second chapter') }
  let!(:second_chapter_table_of_content) { TableOfContent.create!(book: book, edition: edition, chapter: second_chapter) }

  before { sign_in scribe }

  it 'creates a chapter with a Turbo Stream response that refreshes the chapter list' do
    expect do
      post :create,
           params: { table_of_content_id: edition_table_of_content.id, chapter: { title: 'Turbo chapter', subtitle: 'A stream response' } },
           format: :turbo_stream
    end.to change(Chapter, :count).by(1)

    expect(response.media_type).to eq(Mime[:turbo_stream].to_s)
    expect(response.body).to include("target=\"#{ActionView::RecordIdentifier.dom_id(edition, :chapters)}\"")
  end

  it 'reorders chapters with a Turbo Stream response that refreshes the chapter list' do
    put :promote,
        params: { id: second_chapter.id, table_of_content_id: second_chapter_table_of_content.id },
        format: :turbo_stream

    expect(response.media_type).to eq(Mime[:turbo_stream].to_s)
    expect(response.body).to include("target=\"#{ActionView::RecordIdentifier.dom_id(edition, :chapters)}\"")
    expect(second_chapter_table_of_content.reload.ordering).to be < first_chapter_table_of_content.reload.ordering
  end

  it 'updates and removes chapters with Turbo Stream responses' do
    patch :update,
          params: { id: first_chapter.id, table_of_content_id: first_chapter_table_of_content.id, chapter: { title: 'Renamed chapter', subtitle: 'Updated' } },
          format: :turbo_stream

    expect(response.media_type).to eq(Mime[:turbo_stream].to_s)
    expect(response.body).to include("target=\"#{ActionView::RecordIdentifier.dom_id(edition, :chapters)}\"")

    delete :destroy,
           params: { id: second_chapter.id, table_of_content_id: second_chapter_table_of_content.id },
           format: :turbo_stream

    expect(response.media_type).to eq(Mime[:turbo_stream].to_s)
    expect(response.body).to include("target=\"#{ActionView::RecordIdentifier.dom_id(edition, :chapters)}\"")
  end

  it 'keeps the purchase prompt in the adjacent preview and citation controls in the full chapter' do
    allow(Book).to receive(:featured).and_return(book)
    section = Section.create!(heading: 'Building a deck')
    paragraph = Paragraph.create!(text: '**Choose** a theme.')
    citation = Citation.create!(finding: 'An example', source: 'A reference')
    location = { book: book, edition: edition, chapter: first_chapter, section: section }
    TableOfContent.create!(location)
    TableOfContent.create!(location.merge(paragraph: paragraph))
    TableOfContent.create!(location.merge(paragraph: paragraph, citation: citation))
    params = { book_id: book.id, edition_id: edition.id, id: first_chapter.id }

    get :next, params: params
    preview = response.parsed_body.at_css('.read_by_chapter')
    expect(preview.at_css('.paragraph strong').text).to eq('Choose')
    expect(preview.at_css('.paragraph .stripe-button')['data-amount']).to eq(book.price_cents.to_s)
    expect(preview.css('.citation_hider, .next_chapter')).to be_empty

    get :show, params: params
    chapter = response.parsed_body.at_css('.read_by_chapter')
    expect(chapter.css('.stripe-button')).to be_empty
    expect(chapter.at_css('.citation .finding_of_citation').text).to eq(citation.finding)
    expect(chapter.at_css('.citation .source_of_citation').text).to eq(citation.source)
    expect(chapter.css('.next_chapter').length).to eq(2)
  end

  it 'selects a free chapter by its ordered position, including index zero' do
    allow(Date).to receive(:today).and_return(Date.new(2026, 8, 28))
    allow(Book).to receive(:featured).and_return(book)

    get :free, params: { book_id: book.id }

    expect(response).to have_http_status(:ok)
    expect(response.body).to include('First chapter')
    expect(response.body).to include(next_book_chapter_path(book, second_chapter, edition_id: edition.id))
  end
end
