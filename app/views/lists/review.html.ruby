output_buffer << Phlex::HTML.render_in(self) do |html|
  @tag_proposals.each do |proposal|
    concat(div_for proposal, :approval_interface_for do
      html.p do
        html.plain "New tag "
        html.strong { proposal.name }
        html.plain " ("
        concat proposal.slug
        html.plain ") "
        concat proposal.tag_context&.name
      end
      concat render "lists/review_actions", record: proposal
    end)
  end
  html.div(id: "lists") do
    @lists.each do |list|
      concat(div_for list, :approval_interface_for do
        concat reviewable_display_of list
        html.br
        concat render "lists/review_actions", record: list
      end)
    end
  end
end
