output_buffer << Phlex::HTML.render_in(self) do |html|
  html.p(id: "notice") { notice }
  concat link_to 'Edit', edit_purchase_path(@purchase)
  html.plain " |"
  concat link_to 'Back', purchases_path
end
