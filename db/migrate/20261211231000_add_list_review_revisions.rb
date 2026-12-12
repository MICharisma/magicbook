class AddListReviewRevisions < ActiveRecord::Migration[8.1]
  def change
    add_column :lists, :moderation_revision, :integer, null: false, default: 1
    add_column :listed_items, :moderation_revision, :integer, null: false, default: 1
  end
end
