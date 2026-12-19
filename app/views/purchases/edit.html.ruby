output_buffer << Phlex::HTML.render_in(self) do |html|
  html.h1 { "Editing Purchase" }
  concat render 'form', purchase: @purchase
  concat link_to 'Show', @purchase
  html.plain " |"
  concat link_to 'Back', purchases_path
end
