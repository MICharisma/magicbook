output_buffer << Phlex::HTML.render_in(self) do |html|
  html.p { "Use this link to sign in to Ways We Mage:" }
  html.p { link_to 'Sign in to Ways We Mage', @magic_link }
  html.p { "This link expires in 15 minutes and can only be used once." }
end
