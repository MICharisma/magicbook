# frozen_string_literal: true

class MageAccount::Settings < MageAccount::Passwords
  include Phlex::Rails::Helpers::ButtonTo
  register_value_helper :pluralize

  def pending_confirmation(email)
    p(class: "auth-hint") { "Currently waiting confirmation for #{email}." }
  end

  def optional_password(form, minimum:)
    div(class: "field") do
      form.label :password
      span(class: "auth-hint") do
        plain "Leave blank to keep the current password"
        plain "; #{minimum} characters minimum" if minimum
        plain "."
      end
      form.password_field :password, autocomplete: "new-password"
    end
    confirmation_field(form)
  end

  def current_password(form)
    div(class: "field") do
      form.label :current_password
      span(class: "auth-hint") { "Required to save these changes." }
      form.password_field :current_password, autocomplete: "current-password"
    end
  end

  def passkeys(resource)
    section(class: "auth-section") do
      h2 { "Passkeys" }
      p(class: "auth-lede") { "Use a passkey for quick, passwordless sign-in on this device or another trusted one." }
      button(
        type: "button",
        class: "auth-button auth-button-secondary",
        data: {
          passkey_action: "register",
          options_url: registration_options_passkey_path,
          submit_url: register_passkey_path
        }
      ) { "Add a passkey" }
      if resource.passkeys.any?
        p(class: "auth-hint") do
          plain pluralize(resource.passkeys.count, 'passkey')
          plain " saved on this account."
        end
      end
    end
  end

  def cancel_account(url)
    section(class: "auth-section auth-danger") do
      h2 { "Cancel my account" }
      p(class: "auth-lede") { "This removes the mage record. Purchases already made stay with their emails." }
      button_to 'Cancel my account', url,
        data: { confirm: 'Are you sure?' },
        method: :delete,
        class: 'auth-button auth-button-danger'
    end
  end

  def profile_links
    nav(class: "auth-links") do
      link_to "Profile", profile_path
      link_to 'Back', :back
    end
  end
end
