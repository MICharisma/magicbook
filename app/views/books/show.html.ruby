output_buffer << Reading::Book.new(@book).render_in(self) do |page|
  page.heading
  page.tags
  page.contents @book.editions.published.last
end
