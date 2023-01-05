class Users::SessionsController < Devise::SessionsController  
  # POST /destroy
  def destroy
    current_user.index_settings.remove
    current_user.index_searches.remove
    super 
  end
end