class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  protect_from_forgery with: :exception
  skip_before_action :verify_authenticity_token,
    if: -> {request.path.start_with?("/auth/")}
    
  allow_browser versions: :modern
  
   helper_method :current_user, :logged_in?

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def logged_in?
    current_user.present?
  end

  def require_login
    unless logged_in?
      redirect_to root_path, alert: "Please sign in to continue"
    end
  end
end
