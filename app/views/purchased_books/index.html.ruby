output_buffer << Phlex::HTML.render_in(self) do
  @purchased_books.each do |purchased_book|
    concat(div_for purchased_book do
      concat purchased_book.book.title
      concat purchased_book.purchase_id
    end)
  end
end
