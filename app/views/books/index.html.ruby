output_buffer << Phlex::HTML.render_in(self) do |html|
  if current_mage
    html.div(id: 'my_purchases_link') { link_to 'Your Purchases', purchases_path }
  end
  @books.each do |book|
    concat(div_for book, :bookshelf_display_of do
      concat(div_for book, :chapter_count_of do
        concat pluralize book.current_edition.chapters.count, 'chapter'
      end) if book.current_edition
      concat(div_for book, :title_of do
        concat book_title_link book
      end)
      concat(div_for book, :author_of do
        html.plain "by "
        concat book.author
      end)
      concat(div_for book, :price_of do
        concat book.formatted_price
      end)
      concat(div_for book, :actions_with do
        concat begin_reading_link book
        concat add_invitations_link book
      end)
    end)
  end
  if current_user == 'guest'
    html.div(class: 'center') { wwemc_purchase "Purchase for #{Book.featured.formatted_price}" }
  end
end
