class SessionsController < ApplicationController
  skip_before_action :authorize_request, only: [:create]

  def create 
    member = Member.find_by(email: params[:email])
    if member&.authenticate(params[:password])
      token = JsonWebToken.encode( { member_id: member.id })
      render json: { token: token, message: "Login successful", member: member.as_json(except: [:password_digest]) }, status: :ok
    else
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end
end
