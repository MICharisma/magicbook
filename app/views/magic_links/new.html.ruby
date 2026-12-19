output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(render layout: 'devise/shared/panel', locals: {
      kicker: 'Mage account',
      title: 'Email me a sign-in link',
      lede: 'We’ll send a one-time link if this email has an account.'
    } do
    html.div(class: "auth-form") do
      concat(form_with url: magic_link_path, method: :post, data: { turbo: false } do |f|
        html.div(class: "field") do
          concat f.label :email
          concat f.email_field :email, autofocus: true, autocomplete: 'email', required: true
        end
        html.div(class: "actions") { f.submit 'Email sign-in link', class: 'auth-button auth-button-primary' }
      end)
    end
    html.nav(class: "auth-links") { link_to 'Back to sign in', new_mage_session_path }
  end)
end
