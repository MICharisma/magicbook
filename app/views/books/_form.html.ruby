output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(form_for(book) do |f|
    if book.errors.any?
      html.div(id: "error_explanation") do
        html.h2 do
          concat pluralize(book.errors.count, "error")
          html.plain " prohibited this book from being saved:"
        end
        html.ul do
          book.errors.full_messages.each do |message|
            html.li { message }
          end
        end
      end
    end
    html.div(class: "field") do
      concat f.label :title
      concat f.text_field :title
    end
    html.div(class: "field") do
      concat f.label :version
      concat f.text_field :version
    end
    html.div(class: "field") do
      concat f.label :pdf
      concat f.file_field :pdf
    end
    html.div(class: "field") do
      concat f.label :author
      concat f.text_field :author
    end
    html.div(class: "field") do
      concat f.label :price_cents, 'Price (cents)'
      concat f.number_field :price_cents, min: 0, step: 1
    end
    html.div(class: "actions") { f.submit }
  end)
end
