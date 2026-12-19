output_buffer << MageAccount::Panel.new(
  'Resend confirmation', 'We’ll send another confirmation email if this address still needs it.'
).render_in(self) do |page|
  page.account_form resource, as: resource_name, url: confirmation_path(resource_name), html: { method: :post } do |form|
    page.email form, value: (resource.pending_reconfirmation? ? resource.unconfirmed_email : resource.email)
    page.submit form, "Resend confirmation instructions"
  end
  page.account_links
end
