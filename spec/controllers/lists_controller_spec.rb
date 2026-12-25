require 'rails_helper'

RSpec.describe ListsController, type: :controller do
  render_views

  let!(:scribe) do
    Mage.create!(role: :admin,
      email: 'list-review-scribe@example.com',
      password: 'password123',
      password_confirmation: 'password123',
      confirmed_at: Time.current
    )
  end
  let!(:mage) do
    Mage.create!(
      email: 'list-review-owner@example.com',
      password: 'password123',
      password_confirmation: 'password123',
      confirmed_at: Time.current
    )
  end
  let!(:list) { List.create!(mage: mage, name: 'Turbo review list', privacy: 'unreviewed') }
  let!(:featured_book) { create_featured_book! }

  before { sign_in scribe }

  it 'groups the audience, order, and suggestion controls on a new list' do
    get :new
    form = response.parsed_body.at_css('form[action="/lists"]')
    expect(form.css('privacy input[name="list[privacy]"]').length).to eq(3)
    expect(form.css('order input[name="list[mode]"]').length).to eq(3)
    expect(form.css('policy input[name="list[suggestability]"]').length).to eq(3)
  end

  it 'links each edit label to its radio and selects the current list settings' do
    sign_out scribe
    sign_in mage
    list.update!(privacy: :secret, mode: :numbered, suggestability: :languish)
    get :edit, params: { id: list.id }

    form = response.parsed_body.at_css('form.list, .list form')
    choices = form.css('privacy, order, policy')
    expect(choices.size).to eq(9)
    choices.each do |choice|
      expect(choice.at_css('label')['for']).to eq(choice.at_css('input')['id'])
    end
    expect(form.css('input[checked]').map { |input| input['value'] }).to match_array(%w[unreviewed_secret numbered languish])
  end

  it 'keeps the list FAQ answers inside their questions' do
    get :faq
    question = response.parsed_body.at_css('#list_faq question')
    expect(question.text).to include('Can I make a list?')
    expect(question.at_css('answer').text).to include('Any Mage can make a list')
  end

  it "lists pending entries and tag proposals with review revision controls" do
    TagProposal.create!(name: "Artifact deck", slug: "artifact", taggable: list, mage: mage)
    get :review
    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Artifact deck", "revision=1", "status=unreviewed")
  end

  it 'resubmits edits to approved lists even without an audience parameter' do
    list.update!(privacy: :published)
    sign_out scribe
    sign_in mage
    patch :update, params: { id: list.id, list: { name: 'Draft favorites' } }
    expect(list.reload).to be_unreviewed
  end

  it 'keeps pending pinned lists off the index and direct URLs until approval' do
    list.update!(pin: :prominent)
    sign_out scribe
    get :index
    expect(response.body).not_to include(list.name)
    get :show, params: { id: list.to_param }
    expect(response).to have_http_status(:not_found)
    sign_in mage
    get :show, params: { id: list.to_param }
    expect(response.body).to include(list.name)
    patch :update, params: { id: list.id, list: { privacy: 'published' } }
    expect(list.reload).to be_unreviewed
  end

  it 'offers signed-out visitors only published lists to nest' do
    list.update!(privacy: :published)
    List.create!(mage: mage, name: 'Sideboard guide', privacy: :published)
    List.create!(mage: mage, name: 'Unfinished brew', privacy: :draft)
    List.create!(mage: mage, name: 'Friends only', privacy: :secret)
    sign_out scribe
    get :show, params: { id: list.to_param }

    names = response.parsed_body.css('#listed_item_content_id option').map(&:text)
    expect(names).to include('Sideboard guide')
    expect(response.body).not_to include('Unfinished brew')
    expect(response.body).not_to include('Friends only')
  end

  it 'puts the add-item control inside the adder Turbo Frame on the list page' do
    sign_in mage
    get :show, params: { id: list.id }

    frame_id = ActionView::RecordIdentifier.dom_id(list, :new_item_adder_for)
    expect(response).to have_http_status(:ok)
    expect(response.body).to match(/<turbo-frame[^>]+id="#{Regexp.escape(frame_id)}"[^>]*>[\s\S]*#{Regexp.escape(new_list_listed_item_path(list))}[\s\S]*<\/turbo-frame>/)
    expect(response.body).to include('Add an item')
  end

  it 'approves a list with a Turbo Stream response that removes it from review' do
    put :approve, params: { id: list.id, revision: 1, status: "unreviewed" }, format: :turbo_stream

    expect(response.media_type).to eq(Mime[:turbo_stream].to_s)
    expect(response.body).to include("target=\"#{ActionView::RecordIdentifier.dom_id(list, :approval_interface_for)}\"")
    expect(list.reload.privacy).to eq('published')
    expect(MixingBoard::Decision.where(subject: list, actor: scribe, action: 'approve')).to exist
  end

  it 'updates a pin without leaving the current page for a Turbo Stream request' do
    put :update, params: { id: list.id, list: { pin: 'examplary' } }, format: :turbo_stream

    expect(response).to have_http_status(:no_content)
    expect(list.reload.pin).to eq('examplary')
  end
end
