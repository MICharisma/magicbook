output_buffer << MageAccount::Panel.new(
  'Forgot your password?', 'We’ll email reset instructions if this address has an account.'
).render_in(self) do |page|
  page.account_form resource, as: resource_name, url: password_path(resource_name), html: { method: :post } do |form|
    page.email form
    page.submit form, "Email reset instructions"
  end
  page.account_links
end
