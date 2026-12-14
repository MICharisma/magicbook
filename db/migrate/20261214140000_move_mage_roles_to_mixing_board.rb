class MoveMageRolesToMixingBoard < ActiveRecord::Migration[8.1]
  def up
    create_table :moderation_role_assignments, id: :uuid do |t|
      t.string :actor_type, null: false
      t.uuid :actor_id, null: false
      t.string :domain, null: false
      t.string :role, null: false

      t.string :assigned_by_type
      t.uuid :assigned_by_id
      t.text :reason

      t.string :revoked_by_type
      t.uuid :revoked_by_id
      t.datetime :revoked_at

      t.timestamps

      t.index [ :actor_type, :actor_id, :domain ],
        unique: true,
        where: "revoked_at IS NULL",
        name: "idx_moderation_role_assignments_one_active_per_domain"
      t.index [ :domain, :role ], where: "revoked_at IS NULL", name: "idx_moderation_role_assignments_active_roles"
    end

    # A mage without an assignment holds the default 'mage' role, so only admins need rows.
    execute <<~SQL
      INSERT INTO moderation_role_assignments (id, actor_type, actor_id, domain, role, reason, created_at, updated_at)
      SELECT gen_random_uuid(), 'Mage', id, 'magicbook', 'admin', 'Moved from the mages admin column', NOW(), NOW()
      FROM mages WHERE admin
    SQL

    remove_column :mages, :admin
  end

  def down
    add_column :mages, :admin, :boolean, default: false, null: false
    execute <<~SQL
      UPDATE mages SET admin = TRUE
      FROM moderation_role_assignments assignments
      WHERE assignments.actor_type = 'Mage' AND assignments.actor_id = mages.id
        AND assignments.domain = 'magicbook' AND assignments.role = 'admin' AND assignments.revoked_at IS NULL
    SQL
    drop_table :moderation_role_assignments
  end
end
