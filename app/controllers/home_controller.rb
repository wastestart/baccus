class HomeController < ApplicationController
  layout "application_landing"
  def index
    redirect_to calendar_index_path if user_signed_in?
  end
end
