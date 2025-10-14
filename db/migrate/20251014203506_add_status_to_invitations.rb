class AddStatusToInvitations < ActiveRecord::Migration[8.0]
  def change
    add_column :invitations, :status, :integer, default: 0
  end
end
