class UsersController < ApplicationController
  def show
    if user_signed_in?
      @username = current_user.username
      @events = current_user.events
      @attended_events = current_user.attended_events
      @pending_invitations = []
      invitation_ids = current_user.invitations.pending.pluck(:id, :invited_event_id)
      if not invitation_ids.empty?
        invitation_ids.each do |invitation_id|
          @pending_invitations << { invitation_id: invitation_id[0], event_name: Event.find(invitation_id[1]).name }
        end
      end
    else
      redirect_to "/"
    end
  end
end
