output_buffer << Phlex::HTML.render_in(self) do |html|
  html.header(class: 'book_title') { @book.title }
  html.header(class: 'book_author') do
    html.plain "by "
    concat @book.author
  end
  html.p(class: 'book_price') { "Price: #{@book.formatted_price}" }
  concat tagging_panel_for @book
  edition = @book.editions.published.last
  if edition
    concat(div_with_data_for edition, :class => 'syllabus' do
      html.header(class: 'edition') do
        html.plain "version "
        concat edition.version
      end
      @book.table_of_contents.in_edition(edition).chapterish.order(:ordering).map(&:chapter).each do |chapter|
        concat(div_with_data_for chapter do
          html.header(class: 'chapter_title') { link_to chapter.title, chapter_path(chapter, :book_id => @book.id, :edition_id => edition.id), :title => chapter.subtitle }
        end)
      end
    end)
  end
end
