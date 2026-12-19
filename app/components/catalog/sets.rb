# frozen_string_literal: true

class Catalog::Sets < Catalog::Page
  def categories(counts, selected:)
    nav(class: "card-set-filters", aria: { label: "Set categories" }) do
      link_to "Browse", card_sets_path, class: ("selected" if selected == "browseable")
      link_to "All", card_sets_path(category: "all"), class: ("selected" if selected == "all")
      CardSet.categories.each_key do |category|
        link_to "#{category.humanize} (#{counts[category] || 0})", card_sets_path(category:),
          class: ("selected" if selected == category)
      end
    end
  end

  def sets(records)
    div(class: "card-set-grid") do
      records.each do |set|
        article(class: "card-set-card") do
          h2 { link_to set.name, set }
          p(class: "catalog-meta") { metadata(set) }
          p { release_date(set) || "Release date unknown" }
          p(class: "catalog-count") { pluralize(set.cards.count, "card") }
        end
      end
    end
  end

  def set_heading(set)
    heading("Magic set", set.name) do
      p(class: "catalog-meta") { "#{metadata(set)} · #{release_date(set)}" }
    end
  end

  def printings(cards)
    div(class: "card-printing-grid") { cards.each { |card| printing(card) } }
  end

  private

  def metadata(set)
    "#{set.code.upcase} · #{set.category.humanize}"
  end

  def release_date(set)
    set.released_on&.strftime("%B %-d, %Y")
  end

  def printing(card)
    figure(class: "card-printing") do
      link_to card, class: "card-printing-link" do
        image_tag card.image_url, alt: card.name, loading: "lazy" if card.image_url.present?
        figcaption do
          plain card.name
          plain " · ##{card.collector_number}" if card.collector_number.present?
        end
      end
    end
  end
end
