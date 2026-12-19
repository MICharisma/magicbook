output_buffer << MageAccount::Panel.new(
  'Resend unlock instructions', 'If this account is locked, we’ll email a link to unlock it.'
).render_in(self) do |page|
  page.account_form resource, as: resource_name, url: unlock_path(resource_name), html: { method: :post } do |form|
    page.email form
    page.submit form, "Resend unlock instructions"
  end
  page.account_links
end
