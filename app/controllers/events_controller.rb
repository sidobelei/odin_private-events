class EventsController < ApplicationController
  def index
    @past_events = Event.past.and(Event.where(visibility: [ :public ])).to_a
    @upcoming_events = Event.upcoming.and(Event.where(visibility: [ :public ])).to_a

    if user_signed_in?
      attending_created_invited_events = Event.where(id: current_user.attended_events.pluck(:id)).or(Event.where(creator_id: current_user.id)).or(Event.where(id: current_user.invited_events.pluck(:id)))
      attending_created_invited_events.each do |event|
        if event.date < Date.today && !@past_events.include?(event)
          @past_events << event
        elsif event.date >= Date.today && !@upcoming_events.include?(event)
          @upcoming_events << event
        end
      end
    end
  end

  def show
    @event = Event.find(params[:id])
    if user_signed_in?
      attending_created_invited_events = Event.where(id: current_user.attended_events.pluck(:id)).or(Event.where(creator_id: current_user.id)).or(Event.where(id: current_user.invited_events.pluck(:id)))
      unless @event.visibility_public? || attending_created_invited_events.include?(@event)
        redirect_to "/"
      end
    elsif @event.visibility_private?
      redirect_to "/"
    end
    @host = @event.creator.username
    @attendees = []

    @event.attendees.each do |attendee|
      @attendees << attendee.username
    end

    if user_signed_in? and @host == current_user.username
      @invitation = @event.invitations.new
      invited = Invitation.where([ "invited_event_id = ?", @event.id ]).where.not("invitee_id = ?", @event.creator.id).pluck(:invitee_id)
      @non_invitees = User.where.not([ id: invited ]).where.not([ username: @attendees ]).where.not([ "username = ?", @host ]).pluck(:username)

      invitations = @event.invitations.pending.pluck(:invitee_id)
      @invitees = []
      invitations.each do |invitation|
        @invitees << User.find(invitation).username
      end
    end

    if user_signed_in? and @host != current_user.username
      if not @attendees.include?(current_user.username)
        @attend = current_user.attendances.build
      else
        @not_attend = current_user.attendances.where([ "attended_event_id = ?", params[:id] ]).first
      end
    end
  end

  def new
    if user_signed_in?
      @event = current_user.events.build
    else
      redirect_to "/"
    end
  end

  def create
    @event = current_user.events.build(event_params)
    if @event.save
      redirect_to event_path(@event.id)
    else
      render :new
    end
  end

  def edit
    @event = Event.find(params[:id])
    unless user_signed_in? && @event.creator == current_user
      redirect_to "/"
    end
  end

  def update
    @event = Event.find(params[:id])
    if @event.update(event_params)
      redirect_to @event
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event = Event.find(params[:id])
    @invitation = Invitation.where("invitee_id = ? AND invited_event_id = ?", current_user.id, @event.id).first
    if @event.destroy && @invitation.destroy
      redirect_to user_path(current_user)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private
  def event_params
    params.require(:event).permit(:name, :location, :date, :visibility)
  end
end
