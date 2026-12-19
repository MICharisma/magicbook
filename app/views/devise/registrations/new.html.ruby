output_buffer << MageAccount::Passwords.new(
  'Sign up', 'Create an account to keep lists, gifts, and the online edition in one place.'
).render_in(self) do |page|
  page.account_form resource, as: resource_name, url: registration_path(resource_name) do |form|
    page.email form
    page.new_password form, minimum: @minimum_password_length
    page.submit form, "Sign up"
  end
  page.account_links
end
