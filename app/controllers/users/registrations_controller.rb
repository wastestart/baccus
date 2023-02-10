class Users::RegistrationsController < Devise::RegistrationsController  
  def new
    redirect_to new_user_session_path and return if User.where(active: true).count > 0
    super 
  end

  def create
    redirect_to new_user_session_path and return if User.where(active: true).count > 0
    super 
  end
end