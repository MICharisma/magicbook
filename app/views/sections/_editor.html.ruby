output_buffer << Phlex::HTML.render_in(self) do |html|
  section = section_table_of_content.section
  concat(turbo_frame_tag dom_id(section), data: { analytics_frame: "section_editor" } do
    concat(div_with_data_for section do
      concat(div_for section, :data_on do
        concat section_control section_table_of_content
      end)
      concat edit_controls_for_section section_table_of_content
      html.div(id: dom_id(section_table_of_content, :paragraphs)) do
        book.table_of_contents.in_edition(edition).in_chapter(section_table_of_content.chapter).in_section(section).paragraphish.order(:ordering).each do |paragraph_table_of_content|
          concat paragraph_control paragraph_table_of_content
        end
      end
      concat append_to section_table_of_content
    end)
  end)
end
