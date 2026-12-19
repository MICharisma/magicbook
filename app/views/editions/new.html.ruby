output_buffer << Phlex::HTML.render_in(self) do
  concat(form_with :model => @edition do |edition_form|
    concat edition_form.text_field :major, :placeholder => "Major (#{@previous_edition&.major})"
    concat edition_form.text_field :minor, :placeholder => "Minor (#{@previous_edition&.minor})"
    concat edition_form.text_field :patch, :placeholder => "Patch (#{@previous_edition&.patch})"
    concat edition_form.submit
    concat hidden_field_tag :book, :id, :value => params[:book_id]
    concat hidden_field_tag :previous_edition, :id, :value => @previous_edition&.id
  end)
end
