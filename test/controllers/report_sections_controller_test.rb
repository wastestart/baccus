require "test_helper"

class ReportSectionsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @report_section = report_sections(:one)
    sign_in users(:sarah)
  end

  test "should get show" do
    get report_section_path(@report_section, params: {report_parameters: {location_id: nil, include_agency: false},  date: { year: 2021, month: 1 } })
    assert_response :success
  end
end
