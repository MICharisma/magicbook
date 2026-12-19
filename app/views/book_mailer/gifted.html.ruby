output_buffer << Phlex::HTML.render_in(self) do |html|
  if @note.present?
    html.p { @note }
    html.plain "---------------"
  end
  html.p { "I hope you enjoy this e-book and get a kick out of the world's greatest game (Magic)." }
  html.p { "You have access to all future updates of the book, which are published every Wednesday." }
  html.p { "Thank you for supporting Ways We Mage.  If and when you would like to write a book, contact us." }
  html.p { "-Mikey Microphone" }
  html.p { "wayswemage.com" }
end
