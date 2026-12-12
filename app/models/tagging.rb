class Tagging < ApplicationRecord
  belongs_to :tag
  belongs_to :taggable, polymorphic: true
  belongs_to :mage, optional: true

  attr_accessor :reviewed_proposal

  after_create do
    MixingBoard::AutomaticApproval.record!(self, existing_tag: tag) if mage && !mage.admin? && !reviewed_proposal
  end

  validates :tag_id, uniqueness: { scope: [:taggable_type, :taggable_id] }
end
