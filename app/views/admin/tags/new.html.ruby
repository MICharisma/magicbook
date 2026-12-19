output_buffer << Phlex::HTML.render_in(self) do |html|
  html.main(class: "tagging-admin") do
    html.h1 do
      html.plain "Add a tag to "
      concat @tag_context.name
    end
    concat(form_with model: [:admin, @tag_context, @tag] do |form|
      concat render "form", form: form
      concat form.submit "Add tag"
    end)
  end
end
