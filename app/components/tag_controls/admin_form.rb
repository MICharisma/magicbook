# frozen_string_literal: true

class TagControls::AdminForm < Phlex::HTML
  include Phlex::Rails::Helpers::FormWith

  def initialize(context, tag: nil, submit:)
    @context = context
    @tag = tag
    @submit = submit
  end

  def view_template
    record = @tag || @context
    form_with model: [:admin, @context, @tag].compact do |form|
      p { record.errors.full_messages.to_sentence } if record.errors.any?
      name_and_slug(form)
      style_color(form) unless @tag
      form.submit @submit
    end
  end

  private

  def name_and_slug(form)
    p do
      form.label :name, "Name"
      form.text_field :name
    end
    p do
      form.label :slug, "Slug"
      form.text_field :slug
    end
  end

  def style_color(form)
    color = @context.color.presence || HexColor::DEFAULT
    p(class: "tag-context-color", data: { controller: "style-color" }) do
      form.label :color, "Color"
      render TagControls::StyleColor.new(color) do |data|
        form.color_field :color, value: color, data: data
      end
    end
  end
end
