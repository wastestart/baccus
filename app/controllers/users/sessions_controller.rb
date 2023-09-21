class Users::SessionsController < Devise::SessionsController
  layout "application_landing"
  def destroy
    current_user.index_settings.remove
    current_user.index_searches.remove
    super
  end
end
