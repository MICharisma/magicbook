# frozen_string_literal: true

class TagControls::NewTag < TagControls::Panel
  include Phlex::Rails::Helpers::FormWith
  include Phlex::Rails::Helpers::HiddenFieldTag

  def initialize(taggable:, tag:, contexts:)
    @taggable = taggable
    @tag = tag
    @contexts = contexts
  end

  def view_template
    section(class: "tagging-create", id: dom_id(@taggable, :create_tag),
      data: { controller: "create-tag", action: "turbo:submit-end->create-tag#submitted" }) do
      form_with url: admin_tags_path, scope: :tag, class: "tagging-create-form", local: true, data: STREAM do |form|
        name_field(form)
        if @contexts.any?
          render TagControls::StylePicker.new(taggable: @taggable, contexts: @contexts, selected_id: @tag.tag_context_id)
        end
        hidden_fields(form)
        add_button
      end
    end
  end

  private

  def name_field(form)
    if @tag.errors.any?
      p(class: "tagging-errors") { @tag.errors.full_messages.to_sentence }
    end
    form.text_field :name,
      value: @tag.name,
      required: true,
      autocomplete: "off",
      aria: { label: "Tag" },
      data: {
        create_tag_target: "name",
        action: "input->create-tag#slugify"
      }
  end

  def hidden_fields(form)
    form.hidden_field :slug, value: @tag.slug, data: { create_tag_target: "slug" }
    hidden_field_tag :taggable_type, @taggable.class.name
    hidden_field_tag :taggable_id, @taggable.id
  end

  def add_button
    button(
      type: "submit",
      class: "tagging-icon-button tagging-create-submit",
      title: "Add tag",
      aria: { label: "Add tag" }
    ) { "+" }
  end
end
