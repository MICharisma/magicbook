output_buffer << Phlex::HTML.render_in(self) do
  concat(turbo_frame_tag dom_id(@piece, :card_includer_for), data: { analytics_frame: "card_includer" } do
    concat render 'form'
  end)
end
