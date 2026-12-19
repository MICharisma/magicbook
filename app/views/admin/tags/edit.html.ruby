output_buffer << Phlex::HTML.render_in(self) do |html|
  html.main(class: "tagging-admin") do
    html.h1 do
      html.plain "Edit "
      concat @tag.name
    end
    concat(form_with model: [:admin, @tag_context, @tag] do |form|
      concat render "form", form: form
      concat form.submit "Save tag"
    end)
    html.p { link_to "Back to tagging", admin_tag_contexts_path }
  end
end
