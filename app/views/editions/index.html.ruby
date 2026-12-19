output_buffer << Phlex::HTML.render_in(self) do |html|
  @editions.each do |edition|
    concat(div_for edition do
      edition.books.each do |book|
        concat book.title
        html.plain " version "
        concat edition.version
      end
    end)
  end
end
