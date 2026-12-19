# frozen_string_literal: true

class TagControls::Applied < TagControls::Panel
  include Phlex::Rails::Helpers::LinkTo

  def initialize(taggable:, taggings:, editable:)
    @taggable = taggable
    @taggings = taggings
    @editable = editable
  end

  def view_template
    div(class: "tagging-applied", id: dom_id(@taggable, :applied_tags)) do
      if @taggings.any?
        ul(class: "tagging-chips") { sorted_taggings.each { |tagging| chip(tagging) } }
      end
    end
  end

  private

  def sorted_taggings
    @taggings.sort_by { |tagging| [tagging.tag.tag_context&.name.to_s, tagging.tag.name] }
  end

  def chip(tagging)
    tag = tagging.tag
    li(class: ["tagging-chip", ("is-styled" if tag.tag_context)], style: tag_style_css(tag.tag_context)) do
      link_to tag_path(tag), class: "tagging-chip-link" do
        tag_chip_inner(tag)
      end
      remove_button(tagging) if @editable
    end
  end

  def remove_button(tagging)
    button_to "×", admin_tagging_path(tagging),
      method: :delete,
      class: "tagging-chip-remove",
      title: "Remove #{tagging.tag.name}",
      aria: { label: "Remove #{tagging.tag.name}" },
      data: { turbo_confirm: "Remove #{tagging.tag.name}?" },
      form: { data: STREAM }
  end
end
