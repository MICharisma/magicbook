# frozen_string_literal: true

class Landings::Story < Phlex::HTML
  def view_template
    section(id: "homepage") { yield }
  end

  private

  def passage(*paragraphs)
    section { paragraphs.each { |text| section { text } } }
  end
end
