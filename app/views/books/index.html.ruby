output_buffer << Reading::Bookshelf.new.render_in(self) do |shelf|
  shelf.purchases if current_mage
  @books.each { |book| shelf.book book }
  shelf.purchase Book.featured if current_user == "guest"
end
