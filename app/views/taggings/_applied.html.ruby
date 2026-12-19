output_buffer << Phlex::HTML.render_in(self) do |html|
  html.div(class: "tagging-applied", id: dom_id(taggable, :applied_tags)) do
    if taggings.any?
      html.ul(class: "tagging-chips") do
        taggings.sort_by { |tagging| [tagging.tag.tag_context&.name.to_s, tagging.tag.name] }.each do |tagging|
          html.li(
            class: ["tagging-chip", ("is-styled" if tagging.tag.tag_context)],
            style: tag_style_css(tagging.tag.tag_context)
          ) do
            concat(link_to tag_path(tagging.tag), class: "tagging-chip-link" do
              concat tag_chip_inner(tagging.tag)
            end)
            if editable
              concat button_to "×", admin_tagging_path(tagging),
                method: :delete,
                class: "tagging-chip-remove",
                title: "Remove #{tagging.tag.name}",
                aria: { label: "Remove #{tagging.tag.name}" },
                data: { turbo_confirm: "Remove #{tagging.tag.name}?" },
                form: { data: { turbo: true, turbo_stream: true, turbo_frame: "_top" } }
            end
          end
        end
      end
    end
  end
end
