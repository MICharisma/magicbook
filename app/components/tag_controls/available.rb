# frozen_string_literal: true

class TagControls::Available < TagControls::Panel
  register_value_helper :tag_label

  LIMIT = 8

  def initialize(taggable:, tags:)
    @taggable = taggable
    @tags = tags
  end

  def view_template
    section(class: "tagging-apply", id: dom_id(@taggable, :apply_tag),
      data: { controller: "apply-existing-tag", apply_existing_tag_limit_value: LIMIT.to_s }) do
      if @tags.any?
        filter_input if @tags.size > LIMIT
        div(class: "tagging-options", role: "list") { @tags.each { |tag| option(tag) } }
        more_and_empty
      end
    end
  end

  private

  def filter_input
    input(
      type: "search",
      class: "tagging-filter",
      data: { apply_existing_tag_target: "query", action: "input->apply-existing-tag#filter" },
      aria: { label: "Filter tags" },
      autocomplete: "off"
    )
  end

  def option(tag)
    label = [tag.tag_context&.name, tag.name, tag.slug].compact.join(" ")
    div(data: { apply_existing_tag_target: "option", label: }) do
      button_to admin_taggings_path,
        params: { tagging: { tag_id: tag.id, taggable_type: @taggable.class.name, taggable_id: @taggable.id } },
        class: ["tagging-chip", "tagging-option", ("is-styled" if tag.tag_context)],
        style: tag_style_css(tag.tag_context),
        aria: { label: tag_label(tag) },
        form: { class: "tagging-option-form", data: STREAM } do
        tag_chip_inner(tag)
      end
    end
  end

  def more_and_empty
    button(
      type: "button",
      class: "tagging-more",
      hidden: true,
      data: { apply_existing_tag_target: "more", action: "apply-existing-tag#showMore" }
    ) { "More" }
    p(class: "tagging-filter-empty", data: { apply_existing_tag_target: "empty" }, hidden: true) { "None" }
  end
end
