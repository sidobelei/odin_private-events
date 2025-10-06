class AttendancesController < ApplicationController
  def create
    @attending = current_user.attendances.build(attendance_params)
    if @attending.save
      redirect_to user_path(current_user)
    else
      redirect_to event_path(attendance_params[:attended_event_id])
    end
  end

  private
    def attendance_params
      params.require(:attendance).permit(:attended_event_id)
    end
end
