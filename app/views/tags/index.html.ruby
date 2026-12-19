output_buffer << Catalog::Tags.new("tags-page").render_in(self) do |page|
  page.heading "List taxonomy", "Tags", "Browse lists and items by tag. Open a tag to see everything that currently carries it."
  page.groups @tag_contexts, unstyled: @unstyled_tags, counts: @counts
end
