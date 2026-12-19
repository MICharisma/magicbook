output_buffer << Phlex::HTML.render_in(self) do |html|
  concat(div_for @invitation do
    html.p { @invitation.mage.email }
    html.p do
      html.plain "Invited by "
      concat @invitation.inviter.email
    end
    html.p do
      html.plain "Access to: "
      concat @invitation.books.map(&:title).to_sentence
    end
  end)
end
