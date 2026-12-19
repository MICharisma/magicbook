# frozen_string_literal: true

class TagControls::StyleSection < Phlex::HTML
  include Phlex::Rails::Helpers::Routes
  include Phlex::Rails::Helpers::DOMID
  include Phlex::Rails::Helpers::FormWith
  include Phlex::Rails::Helpers::LinkTo
  include Phlex::Rails::Helpers::ButtonTo

  def initialize(context:, lists:)
    @context = context
    @lists = lists
  end

  def view_template
    section(class: "tag-context", id: dom_id(@context)) do
      style_heading
      add_tag
      ul(class: "tag-list") do
        @context.tags.order(:name).each { |tag| tag_entry(tag) }
      end
    end
  end

  private

  def style_heading
    header do
      h2 do
        span(class: "tag-style-swatch", style: "--tag-color: #{@context.color}")
        plain @context.name
      end
      p do
        code { @context.slug }
        plain " · #{@context.kind} · "
        code { @context.color }
      end
      p do
        link_to "Edit style", edit_admin_tag_context_path(@context)
        unless @context.system?
          button_to "Delete style", admin_tag_context_path(@context), method: :delete,
            data: { turbo_confirm: "Delete this tag style?" }
        end
      end
    end
  end

  def add_tag
    div(class: "tag-context-add-tag") do
      h3 { "Add a tag" }
      render TagControls::AdminForm.new(@context, tag: @context.tags.new, submit: "Add tag")
    end
  end

  def tag_entry(tag)
    li(id: dom_id(tag)) do
      div do
        strong { tag.name }
        code { tag.slug }
        span(class: "tag-system") { "system" } if tag.system?
      end
      tag_actions(tag) unless tag.system?
      apply_to_list(tag)
      tagged_lists(tag)
    end
  end

  def tag_actions(tag)
    p do
      link_to "Edit tag", edit_admin_tag_context_tag_path(@context, tag)
      button_to "Delete tag", admin_tag_context_tag_path(@context, tag), method: :delete,
        data: { turbo_confirm: "Delete this tag?" }
    end
  end

  def apply_to_list(tag)
    form_with url: admin_taggings_path, scope: :tagging, class: "tag-list-application" do |form|
      form.hidden_field :tag_id, value: tag.id
      form.label :list_id, "Apply to list"
      form.collection_select :list_id, @lists, :id, :name, { prompt: "Choose a list" }
      form.submit "Apply"
    end
  end

  def tagged_lists(tag)
    list_taggings = tag.taggings.select { |tagging| tagging.taggable_type == "List" }
    if list_taggings.any?
      p(class: "tagged-lists") do
        plain "On: "
        list_taggings.each do |tagging|
          link_to tagging.taggable.name, tagging.taggable
          button_to "Remove", admin_tagging_path(tagging), method: :delete, data: { turbo_confirm: "Remove this tag from the list?" }
        end
      end
    end
  end
end
