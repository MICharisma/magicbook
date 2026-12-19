output_buffer << Phlex::HTML.render_in(self) do |html|
  html.header(class: "mage-head") do
    concat(link_to root_path, class: "mage-mark" do
      html.svg(
        width: "46",
        height: "42",
        viewBox: "0 0 48 44",
        fill: "none",
        stroke: "currentColor",
        stroke_width: "1.6",
        aria: { hidden: "true" }
      ) do |svg|
        svg.path(d: "M24 36Q16 29 5 30V13Q15 13 24 21Q33 13 43 13V30Q32 29 24 36ZM24 21V36M1 17V34Q11 33 24 39Q37 33 47 34V17")
        svg.path(
          fill: "currentColor",
          stroke: "none",
          d: "M24 0L26 7L33 9L26 11L24 18L22 11L15 9L22 7ZM12 3l1 3 3 1-3 1-1 3-1-3-3-1 3-1zM36 3l1 3 3 1-3 1-1 3-1-3-3-1 3-1z"
        )
      end
      html.plain "Ways We Mage"
    end)
    html.nav(aria: { label: "Main" }) do
      concat link_to "Free Chapter", free_book_chapters_path(Book.featured) unless current_page?(root_path)
      concat link_to "Bookshelf", books_path
      concat link_to "Lists", lists_path
      html.button(popovertarget: "catalog-menu") do
        html.plain "Card catalog "
        html.span(aria: { hidden: "true" }) { "⌄" }
      end
      html.div(id: "catalog-menu", popover: true) do
        concat link_to "Sets", card_sets_path
        concat link_to "Functions", card_functions_path
        concat link_to "Tags", tags_path
      end
      concat link_to "Write with us", root_path(anchor: 'authors')
    end
    html.div(class: "mage-access") { login_links }
  end
end
