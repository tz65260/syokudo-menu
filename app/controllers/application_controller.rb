class ApplicationController < ActionController::Base
  before_action :configure_permitted_parameters,
                if: :devise_controller?

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(
      :sign_up,
      keys: [:name, :student_class]
    )
  end

  def after_sign_in_path_for(resource)
  if resource.is_a?(Admin)
    products_path
  else
    menu_path
  end
end
end