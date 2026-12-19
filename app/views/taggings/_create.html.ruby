output_buffer << Phlex::HTML.render_in(self) do |html|
  html.section(
    class: "tagging-create",
    id: dom_id(taggable, :create_tag),
    data: { controller: "create-tag", action: "turbo:submit-end->create-tag#submitted" }
  ) do
    concat(form_with url: admin_tags_path,
      scope: :tag,
      class: "tagging-create-form",
      local: true,
      data: { turbo: true, turbo_stream: true, turbo_frame: "_top" } do |form|
      if tag.errors.any?
        html.p(class: "tagging-errors") { tag.errors.full_messages.to_sentence }
      end
      concat form.text_field :name,
        value: tag.name,
        required: true,
        autocomplete: "off",
        aria: { label: "Tag" },
        data: {
          create_tag_target: "name",
          action: "input->create-tag#slugify"
        }
      if tag_contexts.any?
        selected_context = tag_contexts.detect { |tag_context| tag_context.id == tag.tag_context_id }
        html.div(
          class: "tagging-style-picker#{" is-styled" if selected_context}",
          data: { create_tag_target: "picker" },
          style: (tag_style_css(selected_context)).to_s
        ) do
          html.button(
            type: "button",
            class: "tagging-icon-button tagging-style-trigger",
            data: { create_tag_target: "trigger", action: "click->create-tag#toggleMenu" },
            aria: {
              haspopup: "listbox",
              expanded: "false",
              controls: dom_id(taggable, :tag_style_menu),
              label: (selected_context ? "Style: #{selected_context.name}" : "Choose a style").to_s
            },
            title: (selected_context ? "Style: #{selected_context.name}" : "Choose a style").to_s
          ) { selected_context ? selected_context.name : "#" }
          html.div(
            class: "tagging-style-menu",
            id: dom_id(taggable, :tag_style_menu),
            data: { create_tag_target: "menu" },
            role: "listbox",
            aria: { label: "Style" },
            hidden: true
          ) do
            html.button(
              type: "button",
              role: "option",
              data: { action: "click->create-tag#chooseStyle", style_id: "", style_name: "" },
              aria: { selected: (selected_context ? "false" : "true").to_s },
              class: ("is-selected" unless selected_context).to_s
            ) { "No style" }
            tag_contexts.each do |tag_context|
              html.button(
                type: "button",
                role: "option",
                data: {
                  action: "click->create-tag#chooseStyle",
                  style_id: tag_context.id,
                  style_name: tag_context.name.to_s,
                  style_color: (resolved_tag_style_color(tag_context)).to_s
                },
                aria: { selected: (tag_context.id == selected_context&.id).to_s },
                class: ("is-selected" if tag_context.id == selected_context&.id).to_s,
                style: (tag_style_css(tag_context)).to_s
              ) { tag_context.name }
            end
          end
        end
        html.input(type: "hidden", name: "tag_context_id", value: tag.tag_context_id.to_s, data: { create_tag_target: "style" })
      end
      concat form.hidden_field :slug, value: tag.slug, data: { create_tag_target: "slug" }
      concat hidden_field_tag :taggable_type, taggable.class.name
      concat hidden_field_tag :taggable_id, taggable.id
      html.button(
        type: "submit",
        class: "tagging-icon-button tagging-create-submit",
        title: "Add tag",
        aria: { label: "Add tag" }
      ) { "+" }
    end)
  end
end
