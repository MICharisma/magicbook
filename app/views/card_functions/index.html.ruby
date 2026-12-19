output_buffer << Catalog::Functions.new("function-browser-page").render_in(self) do |page|
  page.introduction
  page.directory @card_functions, inclusive: @inclusive_counts, direct: @direct_counts
end
