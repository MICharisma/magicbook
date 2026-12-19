output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(render layout: 'devise/shared/panel', locals: {
      kicker: 'Mage account',
      title: 'Account settings',
      lede: 'Update the email and password for this mage.'
    } do
    html.div(class: "auth-form") do
      concat(form_for(resource, as: resource_name, url: registration_path(resource_name), html: { method: :put }) do |f|
        concat render 'devise/shared/error_messages', resource: resource
        html.div(class: "field") do
          concat f.label :email
          concat f.email_field :email, autofocus: true, autocomplete: 'email'
        end
        if devise_mapping.confirmable? && resource.pending_reconfirmation?
          html.p(class: "auth-hint") do
            html.plain "Currently waiting confirmation for "
            concat resource.unconfirmed_email
            html.plain "."
          end
        end
        html.div(class: "field") do
          concat f.label :password
          html.span(class: "auth-hint") do
            html.plain "Leave blank to keep the current password"
            if @minimum_password_length
              html.plain "; "
              concat @minimum_password_length
              html.plain " characters minimum"
            end
            html.plain "."
          end
          concat f.password_field :password, autocomplete: 'new-password'
        end
        html.div(class: "field") do
          concat f.label :password_confirmation
          concat f.password_field :password_confirmation, autocomplete: 'new-password'
        end
        html.div(class: "field") do
          concat f.label :current_password
          html.span(class: "auth-hint") { "Required to save these changes." }
          concat f.password_field :current_password, autocomplete: 'current-password'
        end
        html.div(class: "actions") { f.submit 'Save changes', class: 'auth-button auth-button-primary' }
      end)
    end
    html.section(class: "auth-section") do
      html.h2 { "Passkeys" }
      html.p(class: "auth-lede") { "Use a passkey for quick, passwordless sign-in on this device or another trusted one." }
      html.button(
        type: "button",
        class: "auth-button auth-button-secondary",
        data: {
          passkey_action: "register",
          options_url: registration_options_passkey_path,
          submit_url: register_passkey_path
        }
      ) { "Add a passkey" }
      if resource.passkeys.any?
        html.p(class: "auth-hint") do
          concat pluralize(resource.passkeys.count, 'passkey')
          html.plain " saved on this account."
        end
      end
    end
    html.section(class: "auth-section auth-danger") do
      html.h2 { "Cancel my account" }
      html.p(class: "auth-lede") { "This removes the mage record. Purchases already made stay with their emails." }
      concat button_to 'Cancel my account', registration_path(resource_name),
        data: { confirm: 'Are you sure?' },
        method: :delete,
        class: 'auth-button auth-button-danger'
    end
    html.nav(class: "auth-links") do
      concat link_to "Profile", profile_path
      concat link_to 'Back', :back
    end
  end)
end
