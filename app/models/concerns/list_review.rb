module ListReview
  extend ActiveSupport::Concern

  included do
    before_update do
      if changes_to_save.except("ordering", "pin", "updated_at").any? && (unreviewed? || unreviewed_secret?)
        privacy_will_change!
        self.moderation_revision += 1
      end
    end
  end

  def moderation_snapshot
    attributes.slice("id", "name", "description", "designation", "expression", "content_type", "content_id", "list_id", "privacy")
  end

  def apply_moderation_action!(action)
    update!(privacy: action == "reject" ? :rejected : (unreviewed_secret? ? :secret : :published))
  end
end
