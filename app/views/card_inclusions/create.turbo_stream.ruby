if @card_inclusion.persisted?
  turbo_stream.replace dom_id(@piece), listed_item_display(@piece.reload)
else
  target = dom_id(@piece, :card_includer_for)
  turbo_stream.replace target do
    turbo_frame_tag target do
      Phlex::HTML.render_in(self) do |html|
        html.p { 'This card was not found. Check the spelling?' }
        concat render('form')
      end
    end
  end
end
