output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(render layout: 'devise/shared/panel', locals: {
      kicker: 'Mage account',
      title: 'Choose a new password',
      lede: 'Pick something you’ll remember, then sign in with it.'
    } do
    html.div(class: "auth-form") do
      concat(form_for(resource, as: resource_name, url: password_path(resource_name), html: { method: :put }) do |f|
        concat render 'devise/shared/error_messages', resource: resource
        concat f.hidden_field :reset_password_token
        html.div(class: "field") do
          concat f.label :password, 'New password'
          if @minimum_password_length
            html.span(class: "auth-hint") do
              concat @minimum_password_length
              html.plain " characters minimum"
            end
          end
          concat f.password_field :password, autofocus: true, autocomplete: 'new-password', required: true
        end
        html.div(class: "field") do
          concat f.label :password_confirmation, 'Confirm new password'
          concat f.password_field :password_confirmation, autocomplete: 'new-password', required: true
        end
        html.div(class: "actions") { f.submit 'Change my password', class: 'auth-button auth-button-primary' }
      end)
    end
    concat render 'devise/shared/links'
  end)
end
