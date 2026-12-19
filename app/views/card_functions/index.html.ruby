output_buffer << Phlex::HTML.render_in(self) do |html|
  html.main(class: "catalog-page function-browser-page") do
    html.header(class: "function-browser-header") do
      html.p(class: "function-browser-kicker") { "Card concept taxonomy" }
      html.h1 { "What cards do" }
      html.p do
        html.plain "Browse cards by function. A function can belong to more than one broader idea—"
        html.em { "Fight" }
        html.plain ", for example, is both creature combat and damage-based removal."
      end
    end
    html.div(class: "function-grid") do
      @card_functions.each do |card_function|
        html.article(class: "function-card") do
          html.h2 { link_to card_function.name, card_function_path(card_function.slug) }
          if card_function.description.present?
            html.p { card_function.description }
          end
          if card_function.parents.any?
            html.p(class: "function-relations") do
              html.plain "Under "
              concat safe_join(card_function.parents.sort_by(&:name).map { |parent| link_to parent.name, card_function_path(parent.slug) }, ', ')
            end
          end
          if card_function.children.any?
            html.p(class: "function-relations") do
              html.plain "Includes "
              concat safe_join(card_function.children.sort_by(&:name).map { |child| link_to child.name, card_function_path(child.slug) }, ', ')
            end
          end
          html.p(class: "function-counts") do
            html.strong { pluralize(@inclusive_counts.fetch(card_function, 0), 'card') }
            html.plain " in this branch "
            html.span do
              concat @direct_counts.fetch(card_function.id, 0)
              html.plain " directly classified"
            end
          end
        end
      end
    end
  end
end
