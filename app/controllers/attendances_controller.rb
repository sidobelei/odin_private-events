class AttendancesController < ApplicationController
  def create
    @attending = current_user.attendances.build(attendance_params)
    if @attending.save
      if current_user.invitations.include?(Event.find(attendance_params[:attended_event_id]))
        @invite = Invitation.where(invited_event_id: attendance_params[:attended_event_id])
        if @invite.update(status: "accepted")
          redirect_to user_path(current_user)
        else
          redirect_to event_path(attendance_params[:attended_event_id])
        end
      end
      redirect_to user_path(current_user)
    else
      redirect_to event_path(attendance_params[:attended_event_id])
    end
  end

  def destroy
    @attendance = Attendance.find(params[:id])
    @attendance.destroy
    redirect_to event_path(params[:attended_event_id])
  end

  private
    def attendance_params
      params.require(:attendance).permit(:attended_event_id)
    end
end
