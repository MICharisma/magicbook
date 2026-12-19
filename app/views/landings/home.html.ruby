content_for :open_graph, open_graph_tags

output_buffer << Landings::Library.new(Book.featured).render_in(self) do |page|
  page.welcome
  page.destinations
  page.notes do
    page.featured_book
    page.author_invitation
  end
end
