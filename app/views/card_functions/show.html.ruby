output_buffer << Catalog::Functions.new("function-detail-page").render_in(self) do |page|
  page.back "← All card functions", card_functions_path
  page.function_heading @card_function
  page.match_count @card_concepts.total_count
  page.concepts @card_concepts, printings: @preferred_printings
  page.paginate @card_concepts
end
