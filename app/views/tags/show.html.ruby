output_buffer << Phlex::HTML.render_in(self) do |html|
  html.main(class: "catalog-page tags-page") do
    concat link_to "← All tags", tags_path, class: "catalog-back-link"
    html.header(class: "catalog-page-header") do
      html.p(class: "catalog-kicker") { @tag.tag_context ? @tag.tag_context.name : "No style" }
      html.h1 { @tag.name }
    end
    html.section(class: "tag-show-section") do
      html.h2(class: "catalog-result-heading") { pluralize(@listed_items.total_count, "tagged item") }
      if @listed_items.any?
        html.ul(class: "tag-entry-list") do
          @listed_items.each do |listed_item|
            html.li(class: "tag-entry") do
              html.h3 do
                concat link_to listed_item.plaintext_name.presence || "Untitled item",
                  list_path(listed_item.list, anchor: dom_id(listed_item), item: listed_item.url_name)
              end
              html.p do
                html.plain "in "
                concat link_to listed_item.list.name, listed_item.list
              end
            end
          end
        end
        concat paginate @listed_items
      else
        html.p(class: "tags-empty") { "No visible items carry this tag." }
      end
    end
    html.section(class: "tag-show-section") do
      html.h2(class: "catalog-result-heading") { pluralize(@lists.size, "tagged list") }
      if @lists.any?
        html.ul(class: "tag-entry-list") do
          @lists.each do |list|
            html.li(class: "tag-entry") do
              html.h3 { link_to list.name, list }
            end
          end
        end
      else
        html.p(class: "tags-empty") { "No visible lists carry this tag." }
      end
    end
  end
end
