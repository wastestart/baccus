class ReportSectionsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_report_section, only: %i[ show ]

  # GET /report_sections/1 or /report_sections/1.json
  def show
    @results = @report_section.run(params, @report_section.previewable)
  end

  private

    # Use callbacks to share common setup or constraints between actions.
    def set_report_section
      @report_section = ReportSection.find(params[:id])
    end
end
