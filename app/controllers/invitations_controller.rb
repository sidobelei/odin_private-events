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
    @invitation = Invitation.find(params[:id])
    if current_user.id == @invitation.invitee_id && @invitation.pending?
      @event = @invitation.invited_event
      @host = @event.creator.username
    else
      redirect_to "/"
    end
  end

  def update
    @invitation = Invitation.find(params[:id])
    @attendance = current_user.attendances.build(attended_event_id: @invitation.invited_event_id)
    if @invitation.update(status: "accepted") && @attendance.save
      redirect_to event_path(@invitation.invited_event_id)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @invitation = Invitation.find(params[:id])
    if @invitation.destroy
      redirect_to user_path(current_user)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private
  def invitation_params
    params.expect(invitation: [ :invited_event_id, :invitee_username, :status, :invitee_id ])
  end
end
