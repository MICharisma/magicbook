require 'rails_helper'
require Rails.root.join('db/migrate/20261214140000_move_mage_roles_to_mixing_board').to_s

RSpec.describe MoveMageRolesToMixingBoard do
  let(:migration) { described_class.new }
  let(:mages) { Class.new(ApplicationRecord) { self.table_name = 'mages' } }

  around { |example| ActiveRecord::Migration.suppress_messages { example.run } }
  after { Mage.reset_column_information }

  it 'copies each admin into an active magicbook admin assignment and drops the column' do
    migration.down
    Mage.reset_column_information
    admin = mages.create!(email: 'admin@example.test', encrypted_password: '', admin: true)
    reader = mages.create!(email: 'reader@example.test', encrypted_password: '', admin: false)

    migration.up
    Mage.reset_column_information

    expect(MixingBoard::RoleAssignment.active.pluck(:actor_type, :actor_id, :domain, :role))
      .to eq([['Mage', admin.id, 'magicbook', 'admin']])
    expect(Mage.find(admin.id)).to be_admin
    expect(Mage.find(reader.id).role).to eq('mage')
    expect(Mage.column_names).not_to include('admin')
  end

  it 'restores the admin column from active admin assignments on rollback' do
    admin = Fabricate(:mage, role: :admin)
    former_admin = Fabricate(:mage, role: :admin)
    former_admin.assign_role!(:mage)
    reader = Fabricate(:mage)

    migration.down

    expect(mages.where(admin: true).pluck(:id)).to eq([admin.id])
    expect(mages.where(id: [former_admin.id, reader.id]).pluck(:admin)).to eq([false, false])
    expect(ActiveRecord::Base.connection.table_exists?(:moderation_role_assignments)).to be(false)
  end
end
