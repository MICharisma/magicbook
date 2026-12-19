# frozen_string_literal: true

class Landings::FontGuide < Phlex::HTML
  include Phlex::Rails::Helpers::LinkTo

  def view_template
    yield
  end

  def preview
    section(class: "font-preview") { yield }
  end

  def beleren
    p(class: "font-preview-kicker") { "Live on the site — still loaded from GitHub, not copied into the app" }
    h1(class: "font-preview-title") { "Beleren" }
    p(class: "font-preview-lede") do
      plain "Linked from "
      link_to "regularwave/beleren-bold-woff2", "https://github.com/regularwave/beleren-bold-woff2", target: "_blank", rel: "noopener"
      plain " (woff2 of "
      link_to "Saeris/typeface-beleren-bold", "https://github.com/Saeris/typeface-beleren-bold", target: "_blank", rel: "noopener"
      plain "). Unofficial fan webfonts; typeface © Wizards of the Coast."
    end
  end

  def beleren_styles
    div(class: "font-preview-cuts") do
      alphabet "Beleren Bold", "beleren-bold", "Lightning Bolt · Jace, the Mind Sculptor · Hobbit Characters"
      alphabet "Beleren Small Caps", "beleren-small-caps", "Creature — Human Wizard · Instant · Legendary Planeswalker"
      alphabet "Small Caps Italic", "beleren-small-caps-italic", "Flavor text and asides"
    end
  end

  def comparison
    h2 { "On this site" }
    div(class: "font-preview-compare") do
      site_example "Now"
      site_example "Beleren", font: "beleren-bold", kicker: "beleren-small-caps"
      site_example "Fondamento", font: "fondamento"
    end
  end

  def fondamento
    p(class: "font-preview-kicker") { "Already on the site — Google Fonts" }
    h1(class: "font-preview-title fondamento") { "Fondamento" }
    p(class: "font-preview-lede") do
      plain "Calligraphic book face. Chapter titles already use it. Regular and italic from "
      link_to "Google Fonts", "https://fonts.google.com/specimen/Fondamento", target: "_blank", rel: "noopener"
      plain "."
    end
  end

  def fondamento_styles
    div(class: "font-preview-cuts") do
      alphabet "Regular", "fondamento", "Lightning Bolt · Jace, the Mind Sculptor · Hobbit Characters"
      alphabet "Italic", "fondamento-italic", "Creature — Human Wizard · Instant · Legendary Planeswalker"
      article do
        h2 { "As a chapter title" }
        p(class: "fondamento font-preview-chapter") { "The Council of Elrond" }
        p(class: "fondamento-italic") { "A free chapter from the featured book" }
      end
    end
  end

  def other_fonts(fonts)
    fonts.each do |font|
      div(style: "font-family: '#{font}';") do
        plain font
        plain ": = > Pappolidge farnicola est bard rardote ramplingtosh beringe.. frest!"
      end
      br
    end
  end

  private

  def alphabet(title, font, sample)
    article do
      h2 { title }
      p(class: font) { sample }
      p(class: font) { "ABCDEFGHIJKLMNOPQRSTUVWXYZ" }
      p(class: font) { "abcdefghijklmnopqrstuvwxyz 0123456789" }
    end
  end

  def site_example(title, font: nil, kicker: font)
    article do
      h3 { title }
      nav(class: ["header_links font-preview-nav", font || "font-preview-nav-legacy"]) do
        ["Free Chapter", "Bookshelf", "Lists", "Sets", "Functions"].each { |label| a { label } }
      end
      p(class: ["auth-kicker", kicker]) { "Sign in" }
      p(class: ["font-preview-auth-heading", font]) { "Welcome back" }
      p(class: ["font-preview-list-index", font]) { a { "Hobbit Characters" } }
      p(class: ["font-preview-list-name", font]) { "Hobbit Characters" }
      p(class: ["font-preview-item", font]) { "1 · Bilbo Baggins" }
    end
  end
end
