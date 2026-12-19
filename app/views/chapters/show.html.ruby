output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(div_with_data_for @chapter, :class => 'read_by_chapter' do
    concat link_to 'Previous Chapter', chapter_path(@previous_chapter, :book_id => @book.id, :edition_id => @edition.id), :class => 'previous_chapter' if @previous_chapter
    concat link_to 'Next Chapter', chapter_path(@next_chapter, :book_id => @book.id, :edition_id => @edition.id), :class => 'next_chapter' if @next_chapter
    concat clearboth
    html.div(class: 'chapter_title') { @chapter.title }
    concat(div_for @chapter, :subtitle_of do
      html.div(class: 'chapter_subtitle') { @chapter.subtitle }
    end)
    concat tagging_panel_for @chapter
    @book.table_of_contents.in_edition(@edition).in_chapter(@chapter).sectionish.order(:ordering).map(&:section).each do |section|
      concat(div_with_data_for section do
        html.header(class: 'section_heading') { section.heading }
        html.header(class: 'section_subheading') { section.subheading }
        @book.table_of_contents.in_edition(@edition).in_chapter(@chapter).in_section(section).paragraphish.order(:ordering).map(&:paragraph).each do |paragraph|
          concat(div_with_data_for paragraph do
            concat mark_up paragraph.text
            @book.table_of_contents.in_edition(@edition).in_chapter(@chapter).in_section(section).in_paragraph(paragraph).citationish.order(:ordering).map(&:citation).each do |citation|
              concat(div_with_data_for citation do
                concat(div_for citation, :finding_of do
                  concat citation.finding
                end)
                concat link_to 'hide', "javascript: $('##{dom_id(citation)}').hide()", :class => 'citation_hider'
                concat(div_for citation, :source_of do
                  concat citation.source
                end)
              end)
            end
          end)
        end
      end)
    end
    concat link_to 'Previous Chapter', chapter_path(@previous_chapter, :book_id => @book.id, :edition_id => @edition.id), :class => 'previous_chapter' if @previous_chapter
    concat link_to 'Next Chapter', chapter_path(@next_chapter, :book_id => @book.id, :edition_id => @edition.id), :class => 'next_chapter' if @next_chapter
  end)
end
