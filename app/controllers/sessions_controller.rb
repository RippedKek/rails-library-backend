class SessionsController < ApplicationController
  skip_before_action :verify_authenticity_token

  def create 
    member = Member.find_by(email: params[:email])
    if member&.authenticate(params[:password])
      render json: { message: "Login successful", member: member.as_json(except: [:password_digest]) }, status: :ok
    else
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end
end
