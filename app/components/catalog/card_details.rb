# frozen_string_literal: true

class Catalog::CardDetails < Catalog::Page
  def initialize(card, can_manage:, roles:)
    super("card-page")
    @card = card
    @can_manage = can_manage
    @roles = roles
  end

  def detail
    data = { controller: "card-role-assignment", card_role_assignment_url_value: card_card_function_assignments_path(@card) } if assign_roles?
    article(class: "card-detail", data:) { yield }
  end

  def card_heading
    header(class: "card-detail-header") do
      h1 { @card.name }
      printing_details
      if @card.card_concept.card_functions.any?
        p(class: "card-function-links") do
          strong { "Functions: " }
          function_links @card.card_concept.card_functions
        end
      end
    end
  end

  def preview
    return unless @card.image_url.present?

    if @can_manage
      div(class: "role-card-preview", draggable: "true",
        data: { action: "dragstart->card-role-assignment#startDrag dragend->card-role-assignment#endDrag" }) { artwork }
    else
      artwork
    end
  end

  def role_assignment
    return unless assign_roles?

    section(class: "card-role-assignment", aria: { label: "Classify this card" }) do
      p(class: "card-role-assignment-heading") { "Drop the card on every broad role it plays. You can also select a role directly." }
      div(class: "card-role-grid") { @roles.each { |role| role_button(role) } }
    end
  end

  def lists_including_printing(lists)
    return if lists.empty?

    section(class: "card-list-memberships", aria: { label: "Lists including this printing" }) do
      ul { lists.each { |list| li { link_to list.name, list } } }
    end
  end

  private

  def assign_roles?
    @can_manage && @roles.any?
  end

  def printing_details
    p(class: "catalog-meta") do
      if @card.card_set
        link_to @card.card_set.name, card_set_path(@card.card_set)
      else
        plain "Legacy printing"
      end
      plain " · ##{@card.collector_number}" if @card.collector_number.present?
    end
  end

  def artwork
    image_tag @card.image_url, alt: @card.name, class: "card-detail-image"
  end

  def role_button(role)
    assigned = @card.card_concept.card_functions.include?(role)
    button(
      class: "card-role-drop#{' is-assigned' if assigned}",
      type: "button",
      aria: { pressed: assigned.to_s },
      data: {
        card_role_assignment_target: "role",
        role_id: role.id,
        action: "click->card-role-assignment#chooseRole dragover->card-role-assignment#allowDrop dragenter->card-role-assignment#enterDrop dragleave->card-role-assignment#leaveDrop drop->card-role-assignment#drop"
      }
    ) do
      span(class: "card-role-name") { role.name }
      span(class: "card-role-status") { assigned ? 'Assigned' : 'Drop here' }
    end
  end
end
