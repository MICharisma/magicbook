# frozen_string_literal: true

class Reading::FullChapter < Reading::Chapter
  include Phlex::Rails::Helpers::DOMID
  register_output_helper :clearboth

  def heading
    clearboth
    div(class: "chapter_title") { @chapter.title }
    subtitle
  end

  def tags
    tagging_panel_for @chapter
  end

  private

  def path_for(chapter)
    chapter_path(chapter, book_id: @book.id, edition_id: @edition.id)
  end

  def reference(citation)
    div_for(citation, :finding_of) { plain citation.finding.to_s }
    link_to "hide", "javascript: $('##{dom_id(citation)}').hide()", class: "citation_hider"
    div_for(citation, :source_of) { plain citation.source.to_s }
  end
end
