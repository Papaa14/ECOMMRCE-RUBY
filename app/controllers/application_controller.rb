class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  layout :layout_by_resource

   private

  def layout_by_resource
    if devise_controller?
      "devise" # We will create this file next
    else
      "application"
    end
  end

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
  before_action :update_last_seen_at, if: :user_signed_in?
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected
    def after_sign_in_path_for(resource)
    # If they are an admin, you could send them to /admin, 
    # but usually for a storefront it's better to keep them on the shop floor.
    root_path 
  end

  def configure_permitted_parameters
    # Permit the username parameter along with the default Devise parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:username])
    devise_parameter_sanitizer.permit(:account_update, keys: [:username])
  end

  private

  def update_last_seen_at
    # Only update every 5 minutes to save database performance
    if current_user.last_seen_at.nil? || current_user.last_seen_at < 5.minutes.ago
      current_user.update_column(:last_seen_at, Time.current)
    end    
  end  
end
