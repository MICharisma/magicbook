# frozen_string_literal: true

class TagControls::StyleColor < Phlex::HTML
  INPUT = { style_color_target: "input", action: "input->style-color#preview" }.freeze

  def initialize(color)
    @color = color
  end

  def view_template
    span(class: "tag-style-swatch", data: { style_color_target: "swatch" }, style: "--tag-color: #{@color}")
    yield INPUT
    code(data: { style_color_target: "hex" }) { @color }
  end
end
