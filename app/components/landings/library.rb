# frozen_string_literal: true

class Landings::Library < Phlex::HTML
  include Phlex::Rails::Helpers::Routes
  include Phlex::Rails::Helpers::ImageTag
  include Phlex::Rails::Helpers::LinkTo
  include Phlex::Rails::Helpers::MailTo
  register_output_helper :wwemc_purchase

  BOOKS = "M10 22 37 12 56 19V25L29 36 10 29Q6 26 10 22ZM10 22 29 29 56 19M29 29V36M14 31 8 35Q5 39 9 42L30 51 56 40V33L49 30M8 35 30 44 56 33M30 44V51M17 39V50L21 48 25 53V42"
  LISTS = "M19 14Q13 13 13 20V47Q13 54 6 51L4 46H36Q35 52 41 52H9M41 52Q46 52 46 45V22H22Q26 14 19 14H49Q56 14 54 22H46M21 30H36M21 36H30M36 39Q41 26 60 8Q60 26 48 29M51 18 32 44"
  FUNCTIONS = "M23 51 12 54 3 20 18 16M29 47H19V11H44V16M37 15 60 21 51 56 28 50ZM42 43 41 36 36 33 43 32 47 26 48 33 53 36 46 37Z"

  def initialize(book)
    @book = book
  end

  def view_template
    main(id: "main-content", tabindex: -1, class: "mage-library") { yield }
  end

  def welcome
    section(class: "story") do
      image_tag 'enchanted-library.webp', alt: '', fetchpriority: 'high'
      div(class: "story-copy") do
        p(class: "folio") { "Magic: The Gathering" }
        h1 do
          plain "More ways to"
          br
          plain "play "
          em { "Magic." }
        end
        p { "Discover books, lists and new ways to play with the cards you already own." }
        free_chapter
        link_to "Browse books", books_path, class: "ink-link"
      end
    end
  end

  def destinations
    nav(class: "destinations", aria: { label: "Explore Ways We Mage" }) do
      destination books_path, BOOKS, "Bookshelf", "Find your next read"
      destination lists_path, LISTS, "Community lists", "See what other mages play"
      destination card_functions_path, FUNCTIONS, "Card functions", "Explore what cards can do"
    end
  end

  def notes
    section(class: "library-notes") { yield }
  end

  def featured_book
    article do
      p(class: "folio") { "Featured book" }
      h2 { @book.title }
      p { "Twenty ways to enjoy Magic, including nine that cost nothing. Share the book with four friends and pick one to try together." }
      link_to "About the book · #{@book.formatted_price}", wwemc_path, id: 'site_subtitle', class: 'ink-link'
      wwemc_purchase "I want the book", @book
    end
  end

  def author_invitation
    article(id: "authors") do
      p(class: "folio") { "Write with us" }
      h2 { "One idea, several editions." }
      p { "Could your guide to drafting fit a lunch break and a whole weekend? Write a quick introduction and a deeper edition. Share chapters across both and edit them in one place." }
      mail_to ENV['CUSTOMER_SUPPORT_EMAIL_ADDRESS'], 'Pitch a book', subject: 'Ways We Mage book idea', body: "My idea:\n\nWho it’s for:\n\nEditions I imagine:\n", class: 'ink-link'
    end
  end

  private

  def free_chapter
    link_to free_book_chapters_path(@book), class: 'ink-button' do
      svg(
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
      plain "Free Chapter"
    end
  end

  def destination(path, icon, title, description)
    link_to path do
      svg(viewBox: "0 0 64 64", aria: { hidden: "true" }) { |drawing| drawing.path(d: icon) }
      span do
        strong { title }
        plain description
      end
    end
  end
end
