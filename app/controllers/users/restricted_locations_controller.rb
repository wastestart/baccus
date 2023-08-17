class Users::RestrictedLocationsController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!
  before_action :set_user, only: %i[edit update]
  before_action :set_locations, only: %i[edit update]

  def edit
  end

  def update
    respond_to do |format|
      if @user.update(user_params)
        format.html { redirect_to users_path, notice: "User was successfully updated." }
        format.json { render :show, status: :ok, location: @user }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("user-form", partial: "form", locals: {user: @user, locations: @locations}), status: :unprocessable_entity }
      end
    end
  end

  private

  def user_params
    params.require(:user).permit(restricted_locations: [])
  end

  def set_user
    @user = User.find(params[:user_id])
  end

  def set_locations
    @locations = Location.where(active: true).order(:name)
  end
end
