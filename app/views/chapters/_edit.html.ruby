output_buffer << Phlex::HTML.render_in(self) do
  concat(turbo_frame_tag dom_id(chapter), class: 'read_by_chapter' do
    concat(div_with_data_for chapter do
      concat chapter_control chapter_table_of_content
      book.table_of_contents.in_edition(edition).in_chapter(chapter).sectionish.order(:ordering).each do |section_table_of_content|
        concat render 'sections/editor', book: book, edition: edition, section_table_of_content: section_table_of_content
      end
      concat append_to chapter_table_of_content
    end)
  end)
end
