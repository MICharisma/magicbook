output_buffer << Phlex::HTML.render_in(self) do |html|
  @listed_items.each do |listed_item|
    concat(turbo_frame_tag dom_id(listed_item, :approval_interface_for), :class => 'approval_interface_for_listed_item list' do
      concat listed_item_display listed_item
      html.plain "[in "
      concat link_to listed_item.list.name, listed_item.list
      html.plain "]"
      html.br
      concat render "lists/review_actions", record: listed_item
    end)
  end
end
