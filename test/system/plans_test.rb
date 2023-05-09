require "application_system_test_case"

class PlansTest < ApplicationSystemTestCase
  setup do
    @plan = plans(:one)
    @user = users(:bob)
    sign_in @user
  end

  test "visiting the index" do
    visit plans_path
    assert_selector "h1", text: "Plan Templates"
  end

  test "should create plan" do
    visit plans_path
    click_on "New"

    fill_in "Name", with: "I Love it when a Plan Comes together"
    fill_in "Start Date", with: Time.zone.today
    fill_in "Display Position", with: 10
    select "Weekly", from: "Frequency"
    select "MyString1", from: "Location"    
    select "MyString1", from: "Vehicle"
    select "MyString1", from: "Route Type"    
    select "MyString1", from: "Waste Type"
    click_on "Save"

    assert_selector "a", text: "I Love it when a Plan Comes together"
    assert_current_path plans_path
  end

  test "should update Plan" do
    visit plans_path
    click_on "Plan One From Outer Space", match: :first


    fill_in "# Helpers Required", with: 3
    fill_in "Name", with: "Plan One From Inner Space"

    click_on "Save"

    assert_selector "a", text: "Plan One From Inner Space"
    assert_current_path plans_path
  end
end
