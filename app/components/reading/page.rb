# frozen_string_literal: true

class Reading::Page < Phlex::HTML
  include Phlex::Rails::Helpers::Routes
  include Phlex::Rails::Helpers::LinkTo
  register_output_helper :div_with_data_for
  register_output_helper :div_for
  register_output_helper :tagging_panel_for
  register_output_helper :wwemc_purchase

  def view_template
    yield
  end
end
