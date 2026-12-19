output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(form_for(purchase) do |f|
    if purchase.errors.any?
      html.div(id: "error_explanation") do
        html.h2 do
          concat pluralize(purchase.errors.count, "error")
          html.plain " prohibited this purchase from being saved:"
        end
        html.ul do
          purchase.errors.full_messages.each do |message|
            html.li { message }
          end
        end
      end
    end
    html.div(class: "actions") { f.submit }
  end)
end
