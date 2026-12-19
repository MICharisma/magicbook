# frozen_string_literal: true

class TagControls::ProfileColors < Phlex::HTML
  include Phlex::Rails::Helpers::Routes
  include Phlex::Rails::Helpers::FormWith
  register_value_helper :resolved_tag_style_color
  register_output_helper :color_field_tag
  register_output_helper :submit_tag

  def initialize(contexts:)
    @contexts = contexts
  end

  def view_template
    form_with url: profile_path, method: :patch, local: true, class: "auth-form" do
      if @contexts.any?
        ul(class: "profile-style-colors") { @contexts.each { |context| style_row(context) } }
      else
        p(class: "auth-hint") { "No tag styles yet." }
      end
      div(class: "actions") { submit_tag "Save colors", class: "auth-button auth-button-primary" }
    end
  end

  private

  def style_row(context)
    color = resolved_tag_style_color(context)
    li(class: "profile-style-color", data: { controller: "style-color" }) do
      render TagControls::StyleColor.new(color) do |data|
        span(class: "profile-style-name") { context.name }
        color_field_tag "style_colors[#{context.id}]", color, data: data
      end
      button(type: "button", class: "auth-button auth-button-secondary",
        data: { action: "style-color#reset", default_color: context.color.to_s }) { "Use site color" }
    end
  end
end
