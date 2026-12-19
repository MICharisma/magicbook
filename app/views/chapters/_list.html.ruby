output_buffer << Phlex::HTML.render_in(self) do |html|
  html.div(id: dom_id(edition, :chapters)) do
    book.table_of_contents.in_edition(edition).chapterish.order(:ordering).each do |chapter_table_of_content|
      chapter = chapter_table_of_content.chapter
      concat(div_for chapter, :controls_for, :class => 'controls' do
        concat link_to "edit chapter #{chapter_table_of_content.ordering}", edit_as_chapter_path(chapter, book_id: book)
      end)
      concat render 'chapters/edit', chapter: chapter, edition: edition, book: book, chapter_table_of_content: chapter_table_of_content
    end
    concat append_to edition_table_of_content
  end
end
