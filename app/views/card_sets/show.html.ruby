output_buffer << Phlex::HTML.render_in(self) do |html|
  html.main(class: "catalog-page card-set-page") do
    concat link_to '← All sets', card_sets_path, class: 'catalog-back-link'
    html.header(class: "catalog-page-header") do
      html.p(class: "catalog-kicker") { "Magic set" }
      html.h1 { @card_set.name }
      html.p(class: "catalog-meta") do
        concat @card_set.code.upcase
        html.plain " · "
        concat @card_set.category.humanize
        html.plain " · "
        concat @card_set.released_on&.strftime('%B %-d, %Y')
      end
    end
    html.div(class: "card-printing-grid") do
      @cards.each do |card|
        html.figure(class: "card-printing") do
          concat(link_to card, class: 'card-printing-link' do
            if card.image_url.present?
              concat image_tag card.image_url, alt: card.name, loading: 'lazy'
            end
            html.figcaption do
              concat card.name
              if card.collector_number.present?
                html.plain " · #"
                concat card.collector_number
              end
            end
          end)
        end
      end
    end
    concat paginate @cards
  end
end
