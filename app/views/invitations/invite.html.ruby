output_buffer << Phlex::HTML.render_in(self) do |html|
  html.div(class: 'inviting') do
    concat link_to '[Click here to read the book now]', book_path(@purchase.books.first)
    html.p { "You can share the book with four people." }
    html.p { "Enter their email addresses below and we’ll send each of them a copy." }
    if @purchase.invites_remaining.zero?
      html.p do
        html.plain "To share it with more people, "
        concat link_to 'purchase another copy', root_url
        html.plain "."
      end
    end
    html.h3 { "Please ensure that you have permission to email these people." }
    concat(form_with url: submit_invitations_path, local: true, id: 'invitation_form' do
      @purchase.invites_remaining.times do |index|
        invitation = @invitations&.fetch(index, nil)
        concat text_field_tag "email_#{index + 1}", params["email_#{index + 1}"], placeholder: 'email address'
        if invitation&.errors&.any?
          html.p { invitation.errors.full_messages.to_sentence }
        end
        html.br
      end
      concat text_area_tag :message, nil, placeholder: 'Add a message so they know who the gift is from.', size: '60x5'
      html.br
      concat submit_tag 'Send invitations'
      concat hidden_field_tag :purchase_id, @purchase.id
    end)
  end
end
