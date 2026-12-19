content_for :open_graph, open_graph_tags

output_buffer << Landings::Coaching.new.render_in(self) do |page|
  page.puzzles
  page.transferable_skills
  page.sportsmanship
  page.tradeoffs
  page.community
  page.weekly_call
  page.pricing
  page.booking_options
end
