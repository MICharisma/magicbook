output_buffer << Catalog::Tags.new("tags-page").render_in(self) do |page|
  page.back "← All tags", tags_path
  page.heading @tag.tag_context&.name || "No style", @tag.name
  page.tagged_items @listed_items
  page.tagged_lists @lists
end
