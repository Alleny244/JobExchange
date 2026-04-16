class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  # include Pundit::Authorization
  stale_when_importmap_changes

  layout :resolve_layout
  before_action :configure_permitted_parameters, if: :devise_controller?

  private

  def resolve_layout
    devise_controller? ? "devise" : "application"
  end

  def after_sign_in_path_for(_resource)
    jobs_path
  end

  def after_sign_out_path_for(_resource_name)
    new_user_session_path
  end

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :role ])
  end
end
