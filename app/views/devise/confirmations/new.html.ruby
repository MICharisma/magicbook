output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(render layout: 'devise/shared/panel', locals: {
      kicker: 'Mage account',
      title: 'Resend confirmation',
      lede: 'We’ll send another confirmation email if this address still needs it.'
    } do
    html.div(class: "auth-form") do
      concat(form_for(resource, as: resource_name, url: confirmation_path(resource_name), html: { method: :post }) do |f|
        concat render 'devise/shared/error_messages', resource: resource
        html.div(class: "field") do
          concat f.label :email
          concat f.email_field :email, autofocus: true, autocomplete: 'email', required: true,
            value: (resource.pending_reconfirmation? ? resource.unconfirmed_email : resource.email)
        end
        html.div(class: "actions") { f.submit 'Resend confirmation instructions', class: 'auth-button auth-button-primary' }
      end)
    end
    concat render 'devise/shared/links'
  end)
end
