output_buffer << Phlex::HTML.render_in(self) do |html|
  html.section(
    class: "tagging-apply",
    id: dom_id(taggable, :apply_tag),
    data: { controller: "apply-existing-tag", apply_existing_tag_limit_value: "8" }
  ) do
    if available_tags.any?
      if available_tags.size > 8
        html.input(
          type: "search",
          class: "tagging-filter",
          data: { apply_existing_tag_target: "query", action: "input->apply-existing-tag#filter" },
          aria: { label: "Filter tags" },
          autocomplete: "off"
        )
      end
      html.div(class: "tagging-options", role: "list") do
        available_tags.each do |tag|
          html.div(
            data: {
              apply_existing_tag_target: "option",
              label: ([tag.tag_context&.name, tag.name, tag.slug].compact.join(" ")).to_s
            }
          ) do
            concat(button_to admin_taggings_path,
              params: {
                tagging: {
                  tag_id: tag.id,
                  taggable_type: taggable.class.name,
                  taggable_id: taggable.id
                }
              },
              class: ["tagging-chip", "tagging-option", ("is-styled" if tag.tag_context)],
              style: tag_style_css(tag.tag_context),
              aria: { label: tag_label(tag) },
              form: { class: "tagging-option-form", data: { turbo: true, turbo_stream: true, turbo_frame: "_top" } } do
              concat tag_chip_inner(tag)
            end)
          end
        end
      end
      html.button(
        type: "button",
        class: "tagging-more",
        hidden: true,
        data: { apply_existing_tag_target: "more", action: "apply-existing-tag#showMore" }
      ) { "More" }
      html.p(class: "tagging-filter-empty", data: { apply_existing_tag_target: "empty" }, hidden: true) { "None" }
    end
  end
end
