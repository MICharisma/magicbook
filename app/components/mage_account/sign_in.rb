# frozen_string_literal: true

class MageAccount::SignIn < MageAccount::Panel
  register_output_helper :google_sign_in_button

  def credentials(resource, as:, url:, rememberable:)
    div(class: "auth-form") do
      form_for resource, as: as, url: url, data: { turbo: false } do |form|
        email form
        div(class: "field") do
          form.label :password
          form.password_field :password, autocomplete: "current-password", required: true
        end
        if rememberable
          div(class: "field auth-remember") do
            form.check_box :remember_me
            form.label :remember_me
          end
        end
        submit form, "Log in"
      end
    end
  end

  def other_sign_ins
    div(class: "auth-alt", aria: { label: "Other ways to sign in" }) do
      p(class: "auth-alt-label") { "Or continue with" }
      link_to 'Email me a sign-in link', new_magic_link_path, class: 'auth-button auth-button-secondary'
      google_sign_in_button
      button(
        type: "button",
        class: "auth-button auth-button-secondary",
        data: {
          passkey_action: "authenticate",
          options_url: authentication_options_passkey_path,
          submit_url: authenticate_passkey_path
        }
      ) { "Sign in with a passkey" }
    end
  end
end
