output_buffer << Phlex::HTML.render_in(self) do |html|
  content_for :open_graph do
    concat open_graph_tags
  end
  book = Book.featured
  html.main(class: "mage-library") do
    html.section(class: "story") do
      concat image_tag 'enchanted-library.webp', alt: '', fetchpriority: 'high'
      html.div(class: "story-copy") do
        html.p(class: "folio") { "Magic: The Gathering" }
        html.h1 do
          html.plain "More ways to"
          html.br
          html.plain "play "
          html.em { "Magic." }
        end
        html.p { "Discover books, lists and new ways to play with the cards you already own." }
        concat(link_to free_book_chapters_path(book), class: 'ink-button' do
          html.svg(
            width: "21",
            height: "21",
            viewBox: "0 0 24 24",
            stroke: "currentColor",
            fill: "none",
            stroke_width: "1.6",
            aria: { hidden: "true" }
          ) do |svg|
            svg.path(d: "M12 6Q7 3 2 5V20Q7 18 12 21Q17 18 22 20V5Q17 3 12 6V21")
          end
          html.plain "Free Chapter"
        end)
        concat link_to "Browse books", books_path, class: 'ink-link'
      end
    end
    html.nav(class: "destinations", aria: { label: "Explore Ways We Mage" }) do
      concat(link_to books_path do
        html.svg(viewBox: "0 0 64 64", aria: { hidden: "true" }) do |svg|
          svg.path(d: "M10 22 37 12 56 19V25L29 36 10 29Q6 26 10 22ZM10 22 29 29 56 19M29 29V36M14 31 8 35Q5 39 9 42L30 51 56 40V33L49 30M8 35 30 44 56 33M30 44V51M17 39V50L21 48 25 53V42")
        end
        html.span do
          html.strong { "Bookshelf" }
          html.plain "Find your next read"
        end
      end)
      concat(link_to lists_path do
        html.svg(viewBox: "0 0 64 64", aria: { hidden: "true" }) do |svg|
          svg.path(d: "M19 14Q13 13 13 20V47Q13 54 6 51L4 46H36Q35 52 41 52H9M41 52Q46 52 46 45V22H22Q26 14 19 14H49Q56 14 54 22H46M21 30H36M21 36H30M36 39Q41 26 60 8Q60 26 48 29M51 18 32 44")
        end
        html.span do
          html.strong { "Community lists" }
          html.plain "See what other mages play"
        end
      end)
      concat(link_to card_functions_path do
        html.svg(viewBox: "0 0 64 64", aria: { hidden: "true" }) do |svg|
          svg.path(d: "M23 51 12 54 3 20 18 16M29 47H19V11H44V16M37 15 60 21 51 56 28 50ZM42 43 41 36 36 33 43 32 47 26 48 33 53 36 46 37Z")
        end
        html.span do
          html.strong { "Card functions" }
          html.plain "Explore what cards can do"
        end
      end)
    end
    html.section(class: "library-notes") do
      html.article do
        html.p(class: "folio") { "Featured book" }
        html.h2 { book.title }
        html.p { "Twenty ways to enjoy Magic, including nine that cost nothing. Share the book with four friends and pick one to try together." }
        concat link_to "About the book · #{book.formatted_price}", wwemc_path, id: 'site_subtitle', class: 'ink-link'
        concat wwemc_purchase "I want the book", book
      end
      html.article(id: "authors") do
        html.p(class: "folio") { "Write with us" }
        html.h2 { "One idea, several editions." }
        html.p { "Could your guide to drafting fit a lunch break and a whole weekend? Write a quick introduction and a deeper edition. Share chapters across both and edit them in one place." }
        concat mail_to ENV['CUSTOMER_SUPPORT_EMAIL_ADDRESS'], 'Pitch a book', subject: 'Ways We Mage book idea', body: "My idea:\n\nWho it’s for:\n\nEditions I imagine:\n", class: 'ink-link'
      end
    end
  end
end
