output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(render layout: 'devise/shared/panel', locals: {
      kicker: 'Mage account',
      title: 'Forgot your password?',
      lede: 'We’ll email reset instructions if this address has an account.'
    } do
    html.div(class: "auth-form") do
      concat(form_for(resource, as: resource_name, url: password_path(resource_name), html: { method: :post }) do |f|
        concat render 'devise/shared/error_messages', resource: resource
        html.div(class: "field") do
          concat f.label :email
          concat f.email_field :email, autofocus: true, autocomplete: 'email', required: true
        end
        html.div(class: "actions") { f.submit 'Email reset instructions', class: 'auth-button auth-button-primary' }
      end)
    end
    concat render 'devise/shared/links'
  end)
end
