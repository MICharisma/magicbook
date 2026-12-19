output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(render layout: "devise/shared/panel", locals: {
      kicker: "Mage account",
      title: "Profile",
      lede: "Choose your own colors for tag styles. Site defaults apply until you change them."
    } do
    concat(form_with url: profile_path, method: :patch, local: true, class: "auth-form" do
      if @tag_contexts.any?
        html.ul(class: "profile-style-colors") do
          @tag_contexts.each do |tag_context|
            current_color = resolved_tag_style_color(tag_context)
            html.li(class: "profile-style-color", data: { controller: "style-color" }) do
              html.span(
                class: "tag-style-swatch",
                data: { style_color_target: "swatch" },
                style: (tag_style_css(tag_context)).to_s
              )
              html.span(class: "profile-style-name") { tag_context.name }
              concat color_field_tag "style_colors[#{tag_context.id}]", current_color,
                data: { style_color_target: "input", action: "input->style-color#preview" }
              html.code(data: { style_color_target: "hex" }) { current_color }
              html.button(
                type: "button",
                class: "auth-button auth-button-secondary",
                data: { action: "style-color#reset", default_color: tag_context.color.to_s }
              ) { "Use site color" }
            end
          end
        end
      else
        html.p(class: "auth-hint") { "No tag styles yet." }
      end
      html.div(class: "actions") { submit_tag "Save colors", class: "auth-button auth-button-primary" }
    end)
    html.nav(class: "auth-links") { link_to "Account settings", edit_mage_registration_path }
  end)
end
