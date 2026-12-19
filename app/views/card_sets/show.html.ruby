output_buffer << Catalog::Sets.new("card-set-page").render_in(self) do |page|
  page.back "← All sets", card_sets_path
  page.set_heading @card_set
  page.printings @cards
  page.paginate @cards
end
