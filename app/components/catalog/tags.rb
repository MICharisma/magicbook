# frozen_string_literal: true

class Catalog::Tags < Catalog::Page
  include Phlex::Rails::Helpers::DOMID
  register_value_helper :tag_style_css
  register_output_helper :tag_chip_inner

  def groups(contexts, unstyled:, counts:)
    if unstyled.none? && contexts.all? { |context| context.tags.none? }
      p(class: "tags-empty") { "No tags yet." }
      return
    end

    group(unstyled, counts) if unstyled.any?
    contexts.each do |context|
      tags = context.tags.sort_by(&:name)
      group(tags, counts, context:) if tags.any?
    end
  end

  def tagged_items(items)
    matches(items, items.total_count, "tagged item", paginated: true, empty: "No visible items carry this tag.") do |item|
      h3 do
        link_to item.plaintext_name.presence || "Untitled item",
          list_path(item.list, anchor: dom_id(item), item: item.url_name)
      end
      p do
        plain "in "
        link_to item.list.name, item.list
      end
    end
  end

  def tagged_lists(lists)
    matches(lists, lists.size, "tagged list", empty: "No visible lists carry this tag.") do |list|
      h3 { link_to list.name, list }
    end
  end

  private

  def group(tags, counts, context: nil)
    section(class: ["tag-index-group", ("is-styled" if context)], style: (tag_style_css(context).to_s if context)) do
      h2 do
        span(class: "tag-style-swatch") if context
        plain context ? context.name : "No style"
      end
      ul(class: "tag-index-chips") do
        tags.each { |tag| li { chip(tag, counts.fetch(tag.id, 0)) } }
      end
    end
  end

  def chip(tag, count)
    link_to tag_path(tag), class: ["tagging-chip", "tagging-chip-link", ("is-styled" if tag.tag_context)],
      style: tag_style_css(tag.tag_context) do
      tag_chip_inner(tag)
      span(class: "tag-use-count") { count }
    end
  end

  def matches(records, total, noun, empty:, paginated: false)
    section(class: "tag-show-section") do
      result_heading total, noun
      if records.any?
        ul(class: "tag-entry-list") do
          records.each { |record| li(class: "tag-entry") { yield record } }
        end
        paginate records if paginated
      else
        p(class: "tags-empty") { empty }
      end
    end
  end
end
