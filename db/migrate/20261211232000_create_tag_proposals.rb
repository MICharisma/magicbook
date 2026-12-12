class CreateTagProposals < ActiveRecord::Migration[8.1]
  def change
    create_table :tag_proposals, id: :uuid do |t|
      t.references :mage, type: :uuid, null: false, foreign_key: true
      t.references :tag_context, type: :uuid, foreign_key: true
      t.references :taggable, type: :uuid, polymorphic: true, null: false
      t.string :name, null: false
      t.string :slug, null: false
      t.string :moderation_status, default: "pending", null: false
      t.timestamps
    end
  end
end
