output_buffer << Phlex::HTML.render_in(self) do |html|
  purchase_aside = capture do
    html.aside(class: "auth-purchase") do
      html.div(class: "auth-purchase-copy") do
        html.p(class: "auth-kicker") { "New here" }
        html.h2 { "Buy the book" }
        html.p { "A purchase creates your mage account and unlocks the online edition." }
      end
      concat wwemc_purchase 'Buy the book'
    end
  end
  concat(render layout: 'devise/shared/panel', locals: {
      kicker: 'Mage account',
      title: 'Log in',
      lede: 'If you purchased the book or already have an account, sign in here.',
      aside: purchase_aside
    } do
    html.div(class: "auth-form") do
      concat(form_for(resource, as: resource_name, url: session_url(resource_name), data: { turbo: false }) do |f|
        html.div(class: "field") do
          concat f.label :email
          concat f.email_field :email, autofocus: true, autocomplete: 'email', required: true
        end
        html.div(class: "field") do
          concat f.label :password
          concat f.password_field :password, autocomplete: 'current-password', required: true
        end
        if devise_mapping.rememberable?
          html.div(class: "field auth-remember") do
            concat f.check_box :remember_me
            concat f.label :remember_me
          end
        end
        html.div(class: "actions") { f.submit 'Log in', class: 'auth-button auth-button-primary' }
      end)
    end
    html.div(class: "auth-alt", aria: { label: "Other ways to sign in" }) do
      html.p(class: "auth-alt-label") { "Or continue with" }
      concat link_to 'Email me a sign-in link', new_magic_link_path, class: 'auth-button auth-button-secondary'
      concat google_sign_in_button
      html.button(
        type: "button",
        class: "auth-button auth-button-secondary",
        data: {
          passkey_action: "authenticate",
          options_url: authentication_options_passkey_path,
          submit_url: authenticate_passkey_path
        }
      ) { "Sign in with a passkey" }
    end
    concat render 'devise/shared/links'
  end)
end
