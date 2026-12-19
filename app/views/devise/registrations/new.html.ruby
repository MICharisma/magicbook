output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(render layout: 'devise/shared/panel', locals: {
      kicker: 'Mage account',
      title: 'Sign up',
      lede: 'Create an account to keep lists, gifts, and the online edition in one place.'
    } do
    html.div(class: "auth-form") do
      concat(form_for(resource, as: resource_name, url: registration_path(resource_name)) do |f|
        concat render 'devise/shared/error_messages', resource: resource
        html.div(class: "field") do
          concat f.label :email
          concat f.email_field :email, autofocus: true, autocomplete: 'email', required: true
        end
        html.div(class: "field") do
          concat f.label :password
          if @minimum_password_length
            html.span(class: "auth-hint") do
              concat @minimum_password_length
              html.plain " characters minimum"
            end
          end
          concat f.password_field :password, autocomplete: 'new-password', required: true
        end
        html.div(class: "field") do
          concat f.label :password_confirmation
          concat f.password_field :password_confirmation, autocomplete: 'new-password', required: true
        end
        html.div(class: "actions") { f.submit 'Sign up', class: 'auth-button auth-button-primary' }
      end)
    end
    concat render 'devise/shared/links'
  end)
end
