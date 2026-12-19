output_buffer << Phlex::HTML.render_in(self) do |html|
  if form.object.errors.any?
    html.p { form.object.errors.full_messages.to_sentence }
  end
  html.p do
    concat form.label :name, "Name"
    concat form.text_field :name
  end
  html.p do
    concat form.label :slug, "Slug"
    concat form.text_field :slug
  end
  html.p(class: "tag-context-color", data: { controller: "style-color" }) do
    concat form.label :color, "Color"
    html.span(
      class: "tag-style-swatch",
      data: { style_color_target: "swatch" },
      style: "--tag-color: #{form.object.color.presence || HexColor::DEFAULT}"
    )
    concat form.color_field :color, value: form.object.color.presence || HexColor::DEFAULT, data: { style_color_target: "input", action: "input->style-color#preview" }
    html.code(data: { style_color_target: "hex" }) { form.object.color.presence || HexColor::DEFAULT }
  end
end
