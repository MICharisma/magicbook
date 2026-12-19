output_buffer << Phlex::HTML.render_in(self) do |html|
  html.section(class: "font-preview") do
    html.p(class: "font-preview-kicker") { "Live on the site — still loaded from GitHub, not copied into the app" }
    html.h1(class: "font-preview-title") { "Beleren" }
    html.p(class: "font-preview-lede") do
      html.plain "Linked from "
      concat link_to "regularwave/beleren-bold-woff2", "https://github.com/regularwave/beleren-bold-woff2", target: "_blank", rel: "noopener"
      html.plain " (woff2 of "
      concat link_to "Saeris/typeface-beleren-bold", "https://github.com/Saeris/typeface-beleren-bold", target: "_blank", rel: "noopener"
      html.plain "). Unofficial fan webfonts; typeface © Wizards of the Coast."
    end
    html.div(class: "font-preview-cuts") do
      html.article do
        html.h2 { "Beleren Bold" }
        html.p(class: "beleren-bold") { "Lightning Bolt · Jace, the Mind Sculptor · Hobbit Characters" }
        html.p(class: "beleren-bold") { "ABCDEFGHIJKLMNOPQRSTUVWXYZ" }
        html.p(class: "beleren-bold") { "abcdefghijklmnopqrstuvwxyz 0123456789" }
      end
      html.article do
        html.h2 { "Beleren Small Caps" }
        html.p(class: "beleren-small-caps") { "Creature — Human Wizard · Instant · Legendary Planeswalker" }
        html.p(class: "beleren-small-caps") { "ABCDEFGHIJKLMNOPQRSTUVWXYZ" }
        html.p(class: "beleren-small-caps") { "abcdefghijklmnopqrstuvwxyz 0123456789" }
      end
      html.article do
        html.h2 { "Small Caps Italic" }
        html.p(class: "beleren-small-caps-italic") { "Flavor text and asides" }
        html.p(class: "beleren-small-caps-italic") { "ABCDEFGHIJKLMNOPQRSTUVWXYZ" }
        html.p(class: "beleren-small-caps-italic") { "abcdefghijklmnopqrstuvwxyz 0123456789" }
      end
    end
    html.h2 { "On this site" }
    html.div(class: "font-preview-compare") do
      html.article do
        html.h3 { "Now" }
        html.nav(class: "header_links font-preview-nav font-preview-nav-legacy") do
          html.a { "Free Chapter" }
          html.a { "Bookshelf" }
          html.a { "Lists" }
          html.a { "Sets" }
          html.a { "Functions" }
        end
        html.p(class: "auth-kicker") { "Sign in" }
        html.p(class: "font-preview-auth-heading") { "Welcome back" }
        html.p(class: "font-preview-list-index") do
          html.a { "Hobbit Characters" }
        end
        html.p(class: "font-preview-list-name") { "Hobbit Characters" }
        html.p(class: "font-preview-item") { "1 · Bilbo Baggins" }
      end
      html.article do
        html.h3 { "Beleren" }
        html.nav(class: "header_links font-preview-nav beleren-bold") do
          html.a { "Free Chapter" }
          html.a { "Bookshelf" }
          html.a { "Lists" }
          html.a { "Sets" }
          html.a { "Functions" }
        end
        html.p(class: "auth-kicker beleren-small-caps") { "Sign in" }
        html.p(class: "font-preview-auth-heading beleren-bold") { "Welcome back" }
        html.p(class: "font-preview-list-index beleren-bold") do
          html.a { "Hobbit Characters" }
        end
        html.p(class: "font-preview-list-name beleren-bold") { "Hobbit Characters" }
        html.p(class: "font-preview-item beleren-bold") { "1 · Bilbo Baggins" }
      end
      html.article do
        html.h3 { "Fondamento" }
        html.nav(class: "header_links font-preview-nav fondamento") do
          html.a { "Free Chapter" }
          html.a { "Bookshelf" }
          html.a { "Lists" }
          html.a { "Sets" }
          html.a { "Functions" }
        end
        html.p(class: "auth-kicker fondamento") { "Sign in" }
        html.p(class: "font-preview-auth-heading fondamento") { "Welcome back" }
        html.p(class: "font-preview-list-index fondamento") do
          html.a { "Hobbit Characters" }
        end
        html.p(class: "font-preview-list-name fondamento") { "Hobbit Characters" }
        html.p(class: "font-preview-item fondamento") { "1 · Bilbo Baggins" }
      end
    end
  end
  html.section(class: "font-preview") do
    html.p(class: "font-preview-kicker") { "Already on the site — Google Fonts" }
    html.h1(class: "font-preview-title fondamento") { "Fondamento" }
    html.p(class: "font-preview-lede") do
      html.plain "Calligraphic book face. Chapter titles already use it. Regular and italic from "
      concat link_to "Google Fonts", "https://fonts.google.com/specimen/Fondamento", target: "_blank", rel: "noopener"
      html.plain "."
    end
    html.div(class: "font-preview-cuts") do
      html.article do
        html.h2 { "Regular" }
        html.p(class: "fondamento") { "Lightning Bolt · Jace, the Mind Sculptor · Hobbit Characters" }
        html.p(class: "fondamento") { "ABCDEFGHIJKLMNOPQRSTUVWXYZ" }
        html.p(class: "fondamento") { "abcdefghijklmnopqrstuvwxyz 0123456789" }
      end
      html.article do
        html.h2 { "Italic" }
        html.p(class: "fondamento-italic") { "Creature — Human Wizard · Instant · Legendary Planeswalker" }
        html.p(class: "fondamento-italic") { "ABCDEFGHIJKLMNOPQRSTUVWXYZ" }
        html.p(class: "fondamento-italic") { "abcdefghijklmnopqrstuvwxyz 0123456789" }
      end
      html.article do
        html.h2 { "As a chapter title" }
        html.p(class: "fondamento font-preview-chapter") { "The Council of Elrond" }
        html.p(class: "fondamento-italic") { "A free chapter from the featured book" }
      end
    end
  end
  selected_fonts.each do |font|
    html.div(style: "font-family: '#{font}';") do
      concat font
      html.plain ": = > Pappolidge farnicola est bard rardote ramplingtosh beringe.. frest!"
    end
    html.br
  end
end
