output_buffer << Phlex::HTML.render_in(self) do |html|
  html.main(class: "catalog-page card-set-browser") do
    html.header(class: "catalog-page-header") do
      html.p(class: "catalog-kicker") { "Magic card catalog" }
      html.h1 { "Magic sets" }
      html.p { "Browse the printings that make up Magic's many formats and eras." }
    end
    html.nav(class: "card-set-filters", aria: { label: "Set categories" }) do
      concat link_to 'Browse', card_sets_path, class: ('selected' if @selected_category == 'browseable')
      concat link_to 'All', card_sets_path(category: 'all'), class: ('selected' if @selected_category == 'all')
      CardSet.categories.each_key do |category|
        concat link_to "#{category.humanize} (#{@category_counts[category] || 0})", card_sets_path(category: category), class: ('selected' if @selected_category == category)
      end
    end
    html.div(class: "card-set-grid") do
      @card_sets.each do |card_set|
        html.article(class: "card-set-card") do
          html.h2 { link_to card_set.name, card_set }
          html.p(class: "catalog-meta") do
            concat card_set.code.upcase
            html.plain " · "
            concat card_set.category.humanize
          end
          html.p { card_set.released_on&.strftime('%B %-d, %Y') || 'Release date unknown' }
          html.p(class: "catalog-count") { pluralize(card_set.cards.count, 'card') }
        end
      end
    end
    concat paginate @card_sets
  end
end
