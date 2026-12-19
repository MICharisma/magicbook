output_buffer << Phlex::HTML.render_in(self) do |html|
  if resource.errors.any?
    html.div(class: "auth-errors", id: "error_explanation", data: { turbo_cache: "false" }) do
      html.p do
        concat pluralize(resource.errors.count, 'error')
        html.plain " need"
        concat resource.errors.count == 1 ? 's' : ''
        html.plain " your attention:"
      end
      html.ul do
        resource.errors.full_messages.each do |message|
          html.li { message }
        end
      end
    end
  end
end
