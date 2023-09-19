class Users::InvitationChangesController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!
  before_action :set_user

  def update
    if @user.has_pending_invitation?
      User.invite!(email: @user.email)
    end
    redirect_to users_path
  end

  def destroy
    if @user.has_pending_invitation?
      @user.destroy
    end
    redirect_to users_path
  end

  private

  def set_user
    @user = User.find(params[:user_id])
  end
end
