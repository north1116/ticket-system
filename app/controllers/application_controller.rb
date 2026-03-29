class ApplicationController < ActionController::Base
  include Authentication
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  helper_method :current_user


  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
    Rails.logger.debug session[:user_id]

    Rails.logger.debug @current_user
    if @current_user.blank?
      # terminate_session
      redirect_to new_session_path, status: :see_other
    end
  end
end
