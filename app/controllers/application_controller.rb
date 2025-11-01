class ApplicationController < ActionController::Base
  allow_browser versions: :modern

  def after_sign_in_path_for(resource)
    if resource.role == 'admin'
      admin_dashboard_path
    else resource.role == 'user'
      categories_path
    end
  end
end
