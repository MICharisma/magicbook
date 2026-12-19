# frozen_string_literal: true

class TagControls::Panel < Phlex::HTML
  include Phlex::Rails::Helpers::Routes
  include Phlex::Rails::Helpers::DOMID
  include Phlex::Rails::Helpers::ButtonTo
  register_value_helper :tag_style_css
  register_output_helper :tag_chip_inner

  STREAM = { turbo: true, turbo_stream: true, turbo_frame: "_top" }.freeze
end
