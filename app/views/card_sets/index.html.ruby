output_buffer << Catalog::Sets.new("card-set-browser").render_in(self) do |page|
  page.heading "Magic card catalog", "Magic sets", "Browse the printings that make up Magic's many formats and eras."
  page.categories @category_counts, selected: @selected_category
  page.sets @card_sets
  page.paginate @card_sets
end
