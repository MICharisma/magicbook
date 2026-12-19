# frozen_string_literal: true

class Reading::Book < Reading::Page
  def initialize(book)
    @book = book
  end

  def heading
    header(class: "book_title") { @book.title }
    header(class: "book_author") { "by #{@book.author}" }
    p(class: "book_price") { "Price: #{@book.formatted_price}" }
  end

  def tags
    tagging_panel_for @book
  end

  def contents(edition)
    return unless edition

    div_with_data_for edition, class: "syllabus" do
      header(class: "edition") { "version #{edition.version}" }
      @book.table_of_contents.in_edition(edition).chapterish.order(:ordering).map(&:chapter).each do |chapter|
        chapter_link(chapter, edition)
      end
    end
  end

  private

  def chapter_link(chapter, edition)
    div_with_data_for chapter do
      header(class: "chapter_title") do
        link_to chapter.title, chapter_path(chapter, book_id: @book.id, edition_id: edition.id), title: chapter.subtitle
      end
    end
  end
end
