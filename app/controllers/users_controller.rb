class UsersController < ApplicationController
  def show
    @username = current_user.username
    @events = current_user.events
    @attended_events = current_user.attended_events
  end
end
