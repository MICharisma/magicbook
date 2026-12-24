# frozen_string_literal: true

class Catalog::Page < Phlex::HTML
  include Phlex::Rails::Helpers::Routes
  include Phlex::Rails::Helpers::LinkTo
  include Phlex::Rails::Helpers::ImageTag
  register_output_helper :paginate
  register_value_helper :pluralize

  def initialize(style)
    @style = style
  end

  def view_template
    main(id: "main-content", tabindex: -1, class: "catalog-page #{@style}") { yield }
  end

  def back(label, path)
    link_to label, path, class: "catalog-back-link"
  end

  def heading(kicker, title, description = nil)
    header(class: "catalog-page-header") do
      p(class: "catalog-kicker") { kicker }
      h1 { title }
      p { description } if description
      yield if block_given?
    end
  end

  def result_heading(total, noun)
    h2(class: "catalog-result-heading") { pluralize(total, noun) }
  end

  private

  def function_links(functions)
    functions.sort_by(&:name).each_with_index do |function, index|
      plain ", " unless index.zero?
      link_to function.name, card_function_path(function)
    end
  end
end
