output_buffer << Phlex::HTML.render_in(self) do |html|
  if @resource.must_set_password?
    html.p do
      html.plain "News for you, "
      concat @email
      html.plain "!"
    end
    html.p { "You have been given access to the e-book, Ways We Enjoy Magic Cards." }
    html.p { "Use the confirmation link below to choose a password and access future updates." }
  else
    html.p { "I'm so glad that this book is now a part of your collection." }
    html.p { "It surely is no match for the company it keeps there.  But it will be updated weekly, so we made you an account that can access those updates." }
    html.p { "Your account also has the privilege of making lists, as long as they meet our standards and so on." }
    html.p { "This confirmation link will also allow you to create a password." }
  end
  html.p { "You can confirm your account email using this link:" }
  html.p { link_to 'Confirm my account', confirmation_url(@resource, :confirmation_token => @token) }
end
