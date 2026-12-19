output_buffer << Catalog::CardDetails.new(@card, can_manage: can?(:manage, @card), roles: @role_options).render_in(self) do |page|
  page.back "← #{@card.card_set.name}", card_set_path(@card.card_set) if @card.card_set
  page.detail do
    page.card_heading
    page.preview
    page.role_assignment
    page.lists_including_printing @lists
  end
end
