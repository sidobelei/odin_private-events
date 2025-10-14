class AddInviteeRefToInvitations < ActiveRecord::Migration[8.0]
  def change
    add_reference(:invitations, :invitee, foreign_key: { to_table: :users })
  end
end
