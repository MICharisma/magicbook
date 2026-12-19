output_buffer << Phlex::HTML.render_in(self) do
  concat(turbo_frame_tag dom_id(@existing_listed_item || @listed_item), data: { analytics_frame: "listed_item_editor" } do
    concat listed_item_form @listed_item.list, @listed_item
  end)
end
