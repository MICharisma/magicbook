output_buffer << MageAccount::Passwords.new(
  'Set a password', 'One way to keep this account is with a password you can remember. Repeat it silently a few times before you save it.'
).render_in(self) do |page|
  page.establish_access @mage, minimum: @minimum_password_length
end
