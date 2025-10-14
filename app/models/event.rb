class Event < ApplicationRecord
  belongs_to :creator, class_name: "User"
  has_many :attendances, foreign_key: "attended_event_id", dependent: :destroy
  has_many :attendees, through: :attendances
  has_many :invitations, foreign_key: "invited_event_id", dependent: :destroy
  has_many :invitees, through: :invitations

  scope :past, -> { where("date < ?", Date.today) }
  scope :upcoming, -> { where("date >= ?", Date.today) }

  enum :visibility, [ :private, :public ], prefix: :visibility
end
