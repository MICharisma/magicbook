output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(render layout: 'devise/shared/panel', locals: {
      kicker: 'Mage account',
      title: 'Set a password',
      lede: 'One way to keep this account is with a password you can remember. Repeat it silently a few times before you save it.'
    } do
    html.div(class: "auth-form") do
      concat(form_with(model: @mage, as: :mage, url: establish_password_path, html: { method: :put }) do |password_form|
        html.div(class: "field") do
          concat password_form.label :password, 'Password'
          if @minimum_password_length
            html.span(class: "auth-hint") do
              concat @minimum_password_length
              html.plain " characters minimum"
            end
          end
          concat password_form.password_field :password, autofocus: true, autocomplete: 'new-password', required: true
        end
        html.div(class: "field") do
          concat password_form.label :password_confirmation, 'Type it again'
          concat password_form.password_field :password_confirmation, autocomplete: 'new-password', required: true
        end
        html.div(class: "actions") { password_form.submit 'Save this password', class: 'auth-button auth-button-primary' }
        concat password_form.hidden_field :reset_password_token, value: @mage.reset_password_token
      end)
    end
  end)
end
