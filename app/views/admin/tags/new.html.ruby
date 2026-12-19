output_buffer << TagControls::Administration.new.render_in(self) do |page|
  page.h1 { "Add a tag to #{@tag_context.name}" }
  page.tag_form @tag_context, @tag, submit: "Add tag"
end
