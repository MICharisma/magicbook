output_buffer << Phlex::HTML.render_in(self) do |html|
  html.main(class: "catalog-page tags-page") do
    html.header(class: "catalog-page-header") do
      html.p(class: "catalog-kicker") { "List taxonomy" }
      html.h1 { "Tags" }
      html.p { "Browse lists and items by tag. Open a tag to see everything that currently carries it." }
    end
    if @unstyled_tags.none? && @tag_contexts.all? { |tag_context| tag_context.tags.none? }
      html.p(class: "tags-empty") { "No tags yet." }
    else
      if @unstyled_tags.any?
        html.section(class: "tag-index-group") do
          html.h2 { "No style" }
          concat render "tags/chip_list", tags: @unstyled_tags, counts: @counts
        end
      end
      @tag_contexts.each do |tag_context|
        tags = tag_context.tags.sort_by(&:name)
        next if tags.none?
        html.section(class: "tag-index-group is-styled", style: (tag_style_css(tag_context)).to_s) do
          html.h2 do
            html.span(class: "tag-style-swatch")
            concat tag_context.name
          end
          concat render "tags/chip_list", tags: tags, counts: @counts
        end
      end
    end
  end
end
