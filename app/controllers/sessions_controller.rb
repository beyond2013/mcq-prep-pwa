class SessionsController < ApplicationController
  def omniauth
    auth = request.env["omniauth.auth"]
    user = User.from_omniauth(auth)

    session[:user_id] = user.id
    redirect_to root_path, notice: "Signed in successfully"
  end

  def destroy
    Rails.logger.info "LOGOUT CALLED"
    reset_session
    redirect_to root_path, notice: "Logged out"
  end
end

