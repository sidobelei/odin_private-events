class AddAttendedEventRefToAttendances < ActiveRecord::Migration[8.0]
  def change
    add_reference(:attendances, :attended_event, foreign_key: { to_table: :events })
  end
end
