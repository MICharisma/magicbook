output_buffer << Phlex::HTML.render_in(self) do |html|
  html.main(class: "catalog-page function-detail-page") do
    concat link_to '← All card functions', card_functions_path, class: 'catalog-back-link'
    html.header(class: "function-detail-header") do
      html.p(class: "function-browser-kicker") { "Card function" }
      html.h1 { @card_function.name }
      if @card_function.description.present?
        html.p { @card_function.description }
      end
      html.div(class: "function-detail-relations") do
        if @card_function.parents.any?
          html.p do
            html.strong { "Broader ideas: " }
            concat safe_join(@card_function.parents.sort_by(&:name).map { |parent| link_to parent.name, card_function_path(parent.slug) }, ', ')
          end
        end
        if @card_function.children.any?
          html.p do
            html.strong { "More specific: " }
            concat safe_join(@card_function.children.sort_by(&:name).map { |child| link_to child.name, card_function_path(child.slug) }, ', ')
          end
        end
      end
    end
    html.h2(class: "catalog-result-heading") { pluralize(@card_concepts.total_count, 'matching card') }
    html.p(class: "function-result-note") { "Includes cards classified under more specific functions in this branch." }
    html.div(class: "concept-card-grid") do
      @card_concepts.each do |card_concept|
        printing = @preferred_printings[card_concept.id]
        html.article(class: "concept-card") do
          if printing
            concat(link_to card_path(printing), class: 'concept-card-link' do
              if printing.image_url.present?
                concat image_tag printing.image_url, alt: card_concept.name, loading: 'lazy'
              else
                html.span(class: "concept-card-placeholder", aria: { hidden: "true" })
              end
              html.span(class: "concept-card-name") { card_concept.name }
              if printing.card_set
                html.span(class: "concept-card-set") { printing.card_set.name }
              end
            end)
          else
            html.span(class: "concept-card-name") { card_concept.name }
          end
        end
      end
    end
    concat paginate @card_concepts
  end
end
