output_buffer << MageAccount::Settings.new(
  'Account settings', 'Update the email and password for this mage.'
).render_in(self) do |page|
  page.account_form resource, as: resource_name, url: registration_path(resource_name), html: { method: :put } do |form|
    page.email form, required: false
    page.pending_confirmation resource.unconfirmed_email if devise_mapping.confirmable? && resource.pending_reconfirmation?
    page.optional_password form, minimum: @minimum_password_length
    page.current_password form
    page.submit form, "Save changes"
  end
  page.passkeys resource
  page.cancel_account registration_path(resource_name)
  page.profile_links
end
