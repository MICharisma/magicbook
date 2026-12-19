# frozen_string_literal: true

class ListEditor < ListPage
  include Phlex::Rails::Helpers::FormWith

  def initialize(list)
    @list = list
  end

  def view_template
    div(class: "list") do
      form_with model: @list, local: true do |form|
        name_and_description(form)
        audience(form)
        sorting(form)
        suggestions(form)
        field_group(:submission_of) { form.submit }
      end
    end
  end

  private

  def name_and_description(form)
    p(class: "center") { @list.errors.full_messages_for(:name).to_sentence } if @list.errors[:name].present?
    field_group(:name_of) { form.text_field :name, placeholder: "Name the list" }
    field_group(:description_of) { form.text_area :description, placeholder: "Describe the list (optional)" }
  end

  def audience(form)
    field_group(:privacy_options_for) do
      privacy { choice(form, :privacy, :draft, "Draft") }
      privacy { choice(form, :privacy, :unreviewed, "Public") }
      privacy { choice(form, :privacy, :unreviewed_secret, "Just for my invitees") }
    end
  end

  def sorting(form)
    field_group(:sorting_options_for) do
      order { choice(form, :mode, :numbered, "Numbered") }
      order { choice(form, :mode, :ordered, "Ordered") }
      order { choice(form, :mode, :randomized, "Randomized") }
    end
  end

  def suggestions(form)
    field_group(:suggestion_options_for) do
      policy { choice(form, :suggestability, :defer, "No suggestions please") }
      policy { choice(form, :suggestability, :languish, "Allow suggestions but do not notify me") }
      policy { choice(form, :suggestability, :notify, "Notify me") }
    end
  end

  def field_group(prefix, &)
    div(id: dom_id(@list, prefix), class: dom_class(@list, prefix), &)
  end

  def choice(form, field, value, text)
    form.radio_button field, value
    form.label "#{field}_#{value}", text
  end
end
