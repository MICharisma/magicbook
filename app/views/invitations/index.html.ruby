output_buffer << Phlex::HTML.render_in(self) do |html|
  @invitations.each do |invitation|
    concat(div_for invitation do
      concat invitation.mage.email
      html.plain " — invited by "
      concat invitation.inviter.email
    end)
  end
end
