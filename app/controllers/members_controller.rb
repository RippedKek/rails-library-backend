class MembersController < ApplicationController
  skip_before_action :authorize_request, only: [:create]

  def index 
    members = Member.all
    members = members.map do |member|
      member.as_json(except: [:password_digest])
    end
    render json: members, status: :ok
  end

  def create 
    member = Member.new(member_params)
    if member.save
      render json: member, status: :created
    else
      render json: { errors: member.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def member_params
    params.require(:member).permit(:name, :email, :password)
  end
end
