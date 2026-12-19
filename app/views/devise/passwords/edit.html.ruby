output_buffer << MageAccount::Passwords.new(
  'Choose a new password', 'Pick something you’ll remember, then sign in with it.'
).render_in(self) do |page|
  page.account_form resource, as: resource_name, url: password_path(resource_name), html: { method: :put } do |form|
    form.hidden_field :reset_password_token
    page.new_password form, minimum: @minimum_password_length, autofocus: true,
      label: "New password", confirmation: "Confirm new password"
    page.submit form, "Change my password"
  end
  page.account_links
end
