class Users::TogglesController  < ApplicationController
  before_action :authenticate_user!

  def update
    key = params[:key]
    current_user.update_toggle_setting(key) if key.present?
  end
end
