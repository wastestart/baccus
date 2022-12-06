class WasteTypesController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!
  before_action :set_waste_type, only: %i[ show edit update destroy ]

  # GET /waste_types or /waste_types.json
  def index
    @waste_types = WasteType.where(active: true).order(:description)
  end

  # GET /waste_types/1/edit
  def edit
  end

  def create
    @waste_type = WasteType.new(waste_type_params)
  
    respond_to do |format|
      if @waste_type.save
        format.turbo_stream
      else
        format.turbo_stream { render turbo_stream: turbo_stream.replace("#{helpers.dom_id(@waste_type)}_form", partial: "form", locals: { waste_type: @waste_type }) }
      end
    end
  end
  
  def update
    respond_to do |format|
      if @waste_type.update(waste_type_params)
        format.turbo_stream
      else
        format.turbo_stream { render turbo_stream: turbo_stream.replace("#{helpers.dom_id(@waste_type)}_form", partial: "form", locals: { waste_type: @waste_type }) }
      end
    end
  end


  private
    # Use callbacks to share common setup or constraints between actions.
    def set_waste_type
      @waste_type = WasteType.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def waste_type_params
      params.require(:waste_type).permit(:description, :active)
    end
end
