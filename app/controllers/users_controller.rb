class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!

  def index
    @query, page = ransack_query(User, "last_name asc")

    @pagy, @users = pagy(@query.result, page: page)
  end
end
