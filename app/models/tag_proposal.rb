class TagProposal < ApplicationRecord
  belongs_to :mage
  belongs_to :tag_context, optional: true
  belongs_to :taggable, polymorphic: true

  def moderation_snapshot
    attributes.slice("name", "slug", "tag_context_id")
  end

  def settle_review!(action)
    return unless action == "approve"
    unless taggable && mage.tagging_editor_for?(taggable) && !tag_context&.system?
      raise MixingBoard::Conflict, "This tag can no longer be applied."
    end

    tag = Tag.find_or_initialize_by(tag_context: tag_context, slug: slug)
    if tag.persisted? && (tag.system? || tag.name != name)
      raise MixingBoard::Conflict, "Another tag already uses this slug."
    end
    tag.update!(name: name, kind: "user") if tag.new_record?
    tag.taggings.find_or_create_by!(taggable: taggable) do |tagging|
      tagging.mage = mage
      tagging.reviewed_proposal = true
    end
  end
end
