# frozen_string_literal: true

class Reading::Bookshelf < Reading::Page
  register_value_helper :pluralize
  register_output_helper :book_title_link
  register_output_helper :begin_reading_link
  register_output_helper :add_invitations_link

  def purchases
    div(id: "my_purchases_link") { link_to "Your Purchases", purchases_path }
  end

  def book(book)
    edition = book.current_edition
    div_for book, :bookshelf_display_of do
      div_for(book, :chapter_count_of) { plain pluralize(edition.chapters.count, "chapter") } if edition
      div_for(book, :title_of) { book_title_link book }
      div_for(book, :author_of) { plain "by #{book.author}" }
      div_for(book, :price_of) { plain book.formatted_price }
      div_for book, :actions_with do
        begin_reading_link book
        add_invitations_link book
      end
    end
  end

  def purchase(book)
    div(class: "center") { wwemc_purchase "Purchase for #{book.formatted_price}", book }
  end
end
