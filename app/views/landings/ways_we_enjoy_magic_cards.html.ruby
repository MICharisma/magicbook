content_for :open_graph, open_graph_tags

output_buffer << Landings::FeaturedBook.new(Book.featured).render_in(self) do |page|
  page.ways_to_play
  page.purchase "Engaged thinking sounds great!"

  page.combinations
  page.purchase "Ready to humble myself."

  page.formats
  page.purchase "Do tell"

  page.strategy
  page.purchase "I'll be the judge.."

  page.community
  page.purchase "I'll hang with the delight"
end
