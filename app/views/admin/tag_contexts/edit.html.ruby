output_buffer << TagControls::Administration.new.render_in(self) do |page|
  page.h1 { "Edit #{@tag_context.name}" }
  page.style_form @tag_context, submit: "Save style"
  page.back_to_tagging
end
