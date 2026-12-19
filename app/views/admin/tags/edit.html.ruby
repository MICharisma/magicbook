output_buffer << TagControls::Administration.new.render_in(self) do |page|
  page.h1 { "Edit #{@tag.name}" }
  page.tag_form @tag_context, @tag, submit: "Save tag"
  page.back_to_tagging
end
