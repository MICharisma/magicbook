# frozen_string_literal: true

class Reading::Chapter < Reading::Page
  register_output_helper :mark_up

  def initialize(book, edition, chapter)
    @book = book
    @edition = edition
    @chapter = chapter
  end

  def view_template
    div_with_data_for(@chapter, class: "read_by_chapter") { yield }
  end

  def heading
    header(class: "chapter_title") { @chapter.title }
    subtitle
  end

  def navigation(previous, following)
    link_to "Previous Chapter", path_for(previous), class: "previous_chapter" if previous
    link_to "Next Chapter", path_for(following), class: "next_chapter" if following
  end

  def sections
    contents = @book.table_of_contents.in_edition(@edition).in_chapter(@chapter)
    contents.sectionish.order(:ordering).map(&:section).each do |section|
      div_with_data_for section do
        header(class: "section_heading") { section.heading }
        header(class: "section_subheading") { section.subheading }
        paragraphs contents.in_section(section)
      end
    end
  end

  private

  def subtitle
    div_for(@chapter, :subtitle_of) { div(class: "chapter_subtitle") { @chapter.subtitle } }
  end

  def path_for(chapter)
    next_book_chapter_path(@book, chapter, edition_id: @edition.id)
  end

  def paragraphs(contents)
    contents.paragraphish.order(:ordering).map(&:paragraph).each do |paragraph|
      div_with_data_for paragraph do
        paragraph_text(paragraph)
        citations contents.in_paragraph(paragraph)
      end
    end
  end

  def paragraph_text(paragraph)
    mark_up paragraph.text
  end

  def citations(contents)
    contents.citationish.order(:ordering).map(&:citation).each do |citation|
      div_with_data_for(citation) { reference(citation) }
    end
  end

  def reference(citation)
    plain citation.finding.to_s
    plain citation.source.to_s
  end
end
