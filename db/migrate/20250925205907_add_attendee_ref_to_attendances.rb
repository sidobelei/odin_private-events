class AddAttendeeRefToAttendances < ActiveRecord::Migration[8.0]
  def change
    add_reference(:attendances, :attendee, foreign_key: { to_table: :users })
  end
end
