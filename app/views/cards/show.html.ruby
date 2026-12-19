output_buffer << Phlex::HTML.render_in(self) do |html|
  html.main(class: "catalog-page card-page") do
    if @card.card_set
      concat link_to "← #{@card.card_set.name}", card_set_path(@card.card_set), class: 'catalog-back-link'
    end
    assign_roles = can?(:manage, @card) && @role_options.any?
    if assign_roles
      data = { controller: 'card-role-assignment', card_role_assignment_url_value: card_card_function_assignments_path(@card) }
    end
    html.article(class: "card-detail", data: data) do
      html.header(class: "card-detail-header") do
        html.h1 { @card.name }
        html.p(class: "catalog-meta") do
          if @card.card_set
            concat link_to @card.card_set.name, card_set_path(@card.card_set)
          else
            html.plain "Legacy printing"
          end
          if @card.collector_number.present?
            html.plain " · #"
            concat @card.collector_number
          end
        end
        if @card.card_concept.card_functions.any?
          html.p(class: "card-function-links") do
            html.strong { "Functions: " }
            concat safe_join(@card.card_concept.card_functions.sort_by(&:name).map { |card_function| link_to card_function.name, card_function_path(card_function) }, ', ')
          end
        end
      end
      if @card.image_url.present?
        if can?(:manage, @card)
          html.div(
            class: "role-card-preview",
            draggable: "true",
            data: {
              action: "dragstart->card-role-assignment#startDrag dragend->card-role-assignment#endDrag"
            }
          ) { image_tag @card.image_url, alt: @card.name, class: 'card-detail-image' }
        else
          concat image_tag @card.image_url, alt: @card.name, class: 'card-detail-image'
        end
      end
      if assign_roles
        html.section(class: "card-role-assignment", aria: { label: "Classify this card" }) do
          html.p(class: "card-role-assignment-heading") { "Drop the card on every broad role it plays. You can also select a role directly." }
          html.div(class: "card-role-grid") do
            @role_options.each do |role|
              assigned = @card.card_concept.card_functions.include?(role)
              html.button(
                class: "card-role-drop#{' is-assigned' if assigned}",
                type: "button",
                aria: { pressed: assigned.to_s },
                data: {
                  card_role_assignment_target: "role",
                  role_id: role.id,
                  action: "click->card-role-assignment#chooseRole dragover->card-role-assignment#allowDrop dragenter->card-role-assignment#enterDrop dragleave->card-role-assignment#leaveDrop drop->card-role-assignment#drop"
                }
              ) do
                html.span(class: "card-role-name") { role.name }
                html.span(class: "card-role-status") { assigned ? 'Assigned' : 'Drop here' }
              end
            end
          end
        end
      end
      if @lists.any?
        html.section(class: "card-list-memberships", aria: { label: "Lists including this printing" }) do
          html.ul do
            @lists.each do |list|
              html.li { link_to list.name, list }
            end
          end
        end
      end
    end
  end
end
