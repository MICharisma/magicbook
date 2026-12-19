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
end
