output_buffer << TagControls::Administration.new.render_in(self) do |page|
  page.introduction
  page.add_style @tag_context
  page.styles @tag_contexts, lists: @lists
end
