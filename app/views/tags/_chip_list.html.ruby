output_buffer << Phlex::HTML.render_in(self) do |html|
  html.ul(class: "tag-index-chips") do
    tags.each do |tag|
      html.li do
        concat(link_to tag_path(tag), class: ["tagging-chip", "tagging-chip-link", ("is-styled" if tag.tag_context)], style: tag_style_css(tag.tag_context) do
          concat tag_chip_inner(tag)
          html.span(class: "tag-use-count") { counts.fetch(tag.id, 0) }
        end)
      end
    end
  end
end
