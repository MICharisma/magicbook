Rails.application.config.to_prepare do
  MixingBoard.configure do |config|
    config.authorize_adapter = MixingBoard::TableAuthorizer.new(
      domain: :magicbook, role_for: ->(mage) { mage.admin? ? :admin : :mage },
      actor_eligible: ->(actor) { actor.is_a?(Mage) }, owner_of: ->(record) { record.mage }
    )
    config.register_subject "TagProposal", category: :other, owner_column: :mage_id, content_fields: %i[name slug],
      queueable: true, reportable: false, appealable: false
    config.register_tier_lists(list_class: "List", item_class: "ListedItem", owner: :mage)
  end
end
