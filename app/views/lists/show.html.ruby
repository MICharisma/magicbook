output_buffer << Phlex::HTML.render_in(self) do
  concat(div_for @list do
    concat list_masthead @list
    concat tagging_panel_for @list
    concat listed_items_for @list, @listed_items
    concat listed_item_adder_button @list
  end)
  content_for :open_graph do
    concat open_graph_tags_for @list
  end
end
