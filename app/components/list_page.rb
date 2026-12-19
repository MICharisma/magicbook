# The lists and landings stylesheets target these custom elements.
class ListPage < Phlex::HTML
  include Phlex::Rails::Helpers::DOMID
  include Phlex::Rails::Helpers::DOMClass

  register_element :privacy
  register_element :order
  register_element :policy
  register_element :question
  register_element :answer

  def faq(prompt, response)
    question do
      plain prompt
      answer { response }
    end
  end
end
