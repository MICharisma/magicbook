output_buffer << MageAccount::Panel.new(
  'Email me a sign-in link', 'We’ll send a one-time link if this email has an account.'
).render_in(self) do |page|
  page.email_link
  page.nav(class: "auth-links") { page.link_to "Back to sign in", new_mage_session_path }
end
