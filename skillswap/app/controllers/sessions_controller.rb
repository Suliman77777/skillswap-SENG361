class SessionsController < ApplicationController
  def index
    @sessions = Session.includes(:skill, :requester).order(created_at: :desc)
  end

  def new
    @session = Session.new
    @skills = Skill.all
    @users = User.all
  end

  def create
    @skills = Skill.all
    @users = User.all
    @session = Session.new(session_params)
    @session.status = "pending"

    if @session.save
      redirect_to sessions_path, notice: "Session request submitted and awaiting coordinator approval."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def approve
    @session = Session.find(params[:id])
    @session.update(status: "approved")
    redirect_to sessions_path, notice: "Session approved."
  end

  def complete
    @session = Session.find(params[:id])
    @session.update(status: "completed")
    redirect_to sessions_path, notice: "Session marked as completed."
  end

  private

  def session_params
    params.require(:session).permit(:skill_id, :requester_id, :scheduled_at)
  end
end