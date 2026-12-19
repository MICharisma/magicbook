output_buffer << Phlex::HTML.render_in(self) do |html|
  html.h1 { "New Book" }
  concat render 'form', book: @book
  concat link_to 'Back', books_path
end
