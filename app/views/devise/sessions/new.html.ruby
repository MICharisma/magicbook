output_buffer << MageAccount::SignIn.new(
  'Log in', 'If you purchased the book or already have an account, sign in here.', book_offer: true
).render_in(self) do |page|
  page.credentials resource, as: resource_name, url: session_url(resource_name), rememberable: devise_mapping.rememberable?
  page.other_sign_ins
  page.account_links
end
