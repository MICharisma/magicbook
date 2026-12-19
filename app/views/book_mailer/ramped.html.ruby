output_buffer << Phlex::HTML.render_in(self) do |html|
  html.p { "Thank you very much for your willingness to look at this book.  I hope you enjoy it and send me your feedback." }
  html.p do
    html.plain "Your opportunity includes a license to gift this book to four people. If you want to, be sure to visit this page within the next 72 hours: "
    concat link_to 'invite people', invite_invitations_url(purchase_id: @purchase.id, auth_token: @mage.authentication_token)
  end
  html.p { "Your account also ensures access for you and the people you invite to all future updates of the book. Updates are published every Wednesday." }
  html.p { "Last but not least, you can make lists. They can be public or shared only with people you invited." }
  html.p { "Thank you for supporting Ways We Mage.  If and when you would like to write a book, contact us." }
  html.p { "-Mikey Microphone" }
end
