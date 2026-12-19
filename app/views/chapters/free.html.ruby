output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(div_with_data_for @chapter, :class => 'read_by_chapter' do
    concat link_to 'Previous Chapter', next_book_chapter_path(@book, @previous_chapter, :edition_id => @edition.id), :class => 'previous_chapter' if @previous_chapter
    concat link_to 'Next Chapter', next_book_chapter_path(@book, @next_chapter, :edition_id => @edition.id), :class => 'next_chapter' if @next_chapter
    html.header(class: 'chapter_title') { @chapter.title }
    concat(div_for @chapter, :subtitle_of do
      html.div(class: 'chapter_subtitle') { @chapter.subtitle }
    end)
    @book.table_of_contents.in_edition(@edition).in_chapter(@chapter).sectionish.order(:ordering).map(&:section).each do |section|
      concat(div_with_data_for section do
        html.header(class: 'section_heading') { section.heading }
        html.header(class: 'section_subheading') { section.subheading }
        @book.table_of_contents.in_edition(@edition).in_chapter(@chapter).in_section(section).paragraphish.order(:ordering).map(&:paragraph).each do |paragraph|
          concat(div_with_data_for paragraph do
            concat mark_up paragraph.text
            @book.table_of_contents.in_edition(@edition).in_chapter(@chapter).in_section(section).in_paragraph(paragraph).citationish.order(:ordering).map(&:citation).each do |citation|
              concat(div_with_data_for citation do
                concat citation.finding
                concat citation.source
              end)
            end
          end)
        end
      end)
    end
    concat link_to 'Previous Chapter', next_book_chapter_path(@book, @previous_chapter, :edition_id => @edition.id), :class => 'previous_chapter' if @previous_chapter
    concat link_to 'Next Chapter', next_book_chapter_path(@book, @next_chapter, :edition_id => @edition.id), :class => 'next_chapter' if @next_chapter
  end)
end
