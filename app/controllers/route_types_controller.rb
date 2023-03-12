class RouteTypesController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!
  before_action :set_route_type, only: %i[ edit update ]

  # GET /route_types or /route_types.json
  def index
    @route_types = RouteType.where(active: true).order(:description)
  end

  # GET /route_types/1/edit
  def edit
  end

  def create
    @route_type = RouteType.new(route_type_params)
  
    respond_to do |format|
      if @route_type.save
        format.turbo_stream
      else
        format.turbo_stream { render turbo_stream: turbo_stream.replace("#{helpers.dom_id(@route_type)}_form", partial: "form", locals: { route_type: @route_type }) }
      end
    end
  end
  
  def update
    respond_to do |format|
      if @route_type.update(route_type_params)
        format.turbo_stream
      else
        format.turbo_stream { render turbo_stream: turbo_stream.replace("#{helpers.dom_id(@route_type)}_form", partial: "form", locals: { route_type: @route_type }) }
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_route_type
      @route_type = RouteType.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def route_type_params
      params.require(:route_type).permit(:description, :color, :active)
    end
end
