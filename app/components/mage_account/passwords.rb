# frozen_string_literal: true

class MageAccount::Passwords < MageAccount::Panel
  def new_password(form, minimum:, label: nil, confirmation: nil, autofocus: false)
    div(class: "field") do
      form.label :password, label
      span(class: "auth-hint") { "#{minimum} characters minimum" } if minimum
      form.password_field :password, autofocus: autofocus, autocomplete: "new-password", required: true
    end
    confirmation_field(form, label: confirmation, required: true)
  end

  def establish_access(mage, minimum:)
    div(class: "auth-form") do
      form_with model: mage, as: :mage, url: establish_password_path, html: { method: :put } do |form|
        new_password form, minimum: minimum, label: "Password", confirmation: "Type it again", autofocus: true
        submit form, "Save this password"
        form.hidden_field :reset_password_token, value: mage.reset_password_token
      end
    end
  end

  private

  def confirmation_field(form, label: nil, required: false)
    div(class: "field") do
      form.label :password_confirmation, label
      form.password_field :password_confirmation, autocomplete: "new-password", required: required
    end
  end
end
