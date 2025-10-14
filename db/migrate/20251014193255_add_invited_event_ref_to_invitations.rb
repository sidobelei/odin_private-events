class AddInvitedEventRefToInvitations < ActiveRecord::Migration[8.0]
  def change
    add_reference(:invitations, :invited_event, foreign_key: { to_table: :events })
  end
end
