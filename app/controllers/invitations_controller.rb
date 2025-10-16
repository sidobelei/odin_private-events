class InvitationsController < ApplicationController
  def create
    invitee_id = User.where([ "username = ?", invitation_params[:invitee_username] ]).pluck(:id).first
    @invitation = Invitation.new(invited_event_id: invitation_params[:invited_event_id], invitee_id: invitee_id)
    if @invitation.save
      redirect_to event_path(invitation_params[:invited_event_id])
    else
      redirect_to event_path(invitation_params[:invited_event_id]), status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
  end

  def destroy
  end

  private
  def invitation_params
    params.expect(invitation: [ :invited_event_id, :invitee_username, :status, :invitee_id ])
  end
end
