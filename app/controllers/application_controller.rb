class ApplicationController < ActionController::API
  before_action :authorize_request

  private

  def authorize_request
    header = request.headers["Authorization"]
    header = header.split(" ").last if header
    decoded = JsonWebToken.decode(header)

    if decoded
      @current_member = Member.find_by(id: decoded[:member_id])
    end

    render json: { error: "Unauthorized" }, status: :unauthorized unless @current_member
  end
end
