# frozen_string_literal: true

class Catalog::Functions < Catalog::Page
  def introduction
    header(class: "function-browser-header") do
      p(class: "function-browser-kicker") { "Card concept taxonomy" }
      h1 { "What cards do" }
      p do
        plain "Browse cards by function. A function can belong to more than one broader idea—"
        em { "Fight" }
        plain ", for example, is both creature combat and damage-based removal."
      end
    end
  end

  def directory(functions, inclusive:, direct:)
    div(class: "function-grid") do
      functions.each do |function|
        article(class: "function-card") do
          h2 { link_to function.name, card_function_path(function) }
          description(function)
          related("Under ", function.parents)
          related("Includes ", function.children)
          counts(inclusive.fetch(function, 0), direct.fetch(function.id, 0))
        end
      end
    end
  end

  def function_heading(function)
    header(class: "function-detail-header") do
      p(class: "function-browser-kicker") { "Card function" }
      h1 { function.name }
      description(function)
      div(class: "function-detail-relations") do
        related("Broader ideas: ", function.parents, detail: true)
        related("More specific: ", function.children, detail: true)
      end
    end
  end

  def match_count(total)
    result_heading total, "matching card"
    p(class: "function-result-note") { "Includes cards classified under more specific functions in this branch." }
  end

  def concepts(cards, printings:)
    div(class: "concept-card-grid") do
      cards.each { |card| concept(card, printings[card.id]) }
    end
  end

  private

  def description(function)
    p { function.description } if function.description.present?
  end

  def related(label, functions, detail: false)
    return if functions.empty?

    p(class: ("function-relations" unless detail)) do
      if detail
        strong { label }
      else
        plain label
      end
      function_links functions
    end
  end

  def counts(inclusive, direct)
    p(class: "function-counts") do
      strong { pluralize(inclusive, "card") }
      plain " in this branch "
      span { "#{direct} directly classified" }
    end
  end

  def concept(card_concept, printing)
    article(class: "concept-card") do
      if printing
        link_to card_path(printing), class: 'concept-card-link' do
          if printing.image_url.present?
            image_tag printing.image_url, alt: card_concept.name, loading: 'lazy'
          else
            span(class: "concept-card-placeholder", aria: { hidden: "true" })
          end
          span(class: "concept-card-name") { card_concept.name }
          if printing.card_set
            span(class: "concept-card-set") { printing.card_set.name }
          end
        end
      else
        span(class: "concept-card-name") { card_concept.name }
      end
    end
  end
end
