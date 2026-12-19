output_buffer << Phlex::HTML.render_in(self) do |html|
  html.div(class: 'purchases') do
    @purchases.each do |purchase|
      concat(div_for purchase do
        concat(div_for purchase, :date_of do
          html.plain "On "
          concat purchase.created_at.strftime("%B %d")
          html.plain " you bought"
        end)
        purchase.books.each do |book|
          concat link_to book.title, book
        end
        if purchase.invitations.present?
          html.plain " and shared with "
          concat(div_for purchase, :people_with_access_to do
            purchase.invitations.each do |invitation|
              concat(div_for invitation do
                concat invitation.mage.email
              end)
            end
          end)
        end
        if purchase.can_invite?
          concat link_to 'Invite people', invite_invitations_path(purchase_id: purchase.id)
        end
      end)
    end
  end
end
