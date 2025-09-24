class UsersController < ApplicationController
  def show
    @username = current_user.username
    @events = current_user.events
  end
end
