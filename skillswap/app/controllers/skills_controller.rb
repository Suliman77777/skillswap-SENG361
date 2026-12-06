class SkillsController < ApplicationController
  def index
    @skills = Skill.includes(:user).order(created_at: :desc)
  end

  def new
    @skill = Skill.new
    @users = User.all
  end

  def create
    @users = User.all
    @skill = Skill.new(skill_params)
    @skill.user ||= User.first

    if @skill.save
      redirect_to skills_path, notice: "Skill offer published successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def skill_params
    params.require(:skill).permit(:title, :category, :description, :user_id)
  end
end