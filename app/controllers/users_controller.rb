class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!

  def index
    @query, page = ransack_query(User, "last_name asc")

    @pagy, @users = pagy(@query.result, page: page)

    @locations = Location.all
  end

  def update
    @user = User.find(params[:id])
    @user.update(user_params)

    redirect_to users_path
  end

  private

  def user_params
    params.require(:user).permit(:admin, :active, :read_only, :report_viewer, :employee_only)
  end
end
