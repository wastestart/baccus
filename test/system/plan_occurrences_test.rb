require "application_system_test_case"

class PlanOccurrencesTest < ApplicationSystemTestCase
  setup do
    @plan_occurrence = plan_occurrences(:one)
    @user = users(:bob)
    sign_in @user    
  end

  test "visiting the index" do
    visit plan_occurrences_path
    assert_selector "h1", text: "Plan Occurrences for #{Time.zone.today.strftime("%A %d %B %Y")}"
  end
  
end
