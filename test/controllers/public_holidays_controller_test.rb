require "test_helper"

class PublicHolidaysControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @bob = users(:bob)
    @sarah = users(:sarah)
    @public_holiday = public_holidays(:one)
  end

  test "should get index" do
    sign_in @bob
    get public_holidays_path
    assert_response :success
  end

  test "should not get index not admin" do
    sign_in @sarah
    get public_holidays_path
    assert_redirected_to root_path
  end

  test "should get new" do
    sign_in @bob
    get new_public_holiday_path
    assert_response :success
  end

  test "should not get new not admin" do
    sign_in @sarah
    get new_public_holiday_path
    assert_redirected_to root_path
  end

  test "should create public_holiday" do
    sign_in @bob
    assert_difference("PublicHoliday.count") do
      post public_holidays_path, params: { public_holiday: { active: @public_holiday.active, date: @public_holiday.date + 1.day, description: @public_holiday.description } }
    end

    assert_redirected_to public_holidays_path
  end

  test "should not create public_holiday unique" do
    sign_in @bob
    assert_no_difference("PublicHoliday.count") do
      post public_holidays_path, params: { public_holiday: { active: @public_holiday.active, date: @public_holiday.date, description: @public_holiday.description } }
    end

    assert_template :new
  end

  test "should get edit" do
    sign_in @bob
    get edit_public_holiday_path(@public_holiday)
    assert_response :success
  end

  test "should update public_holiday" do
    sign_in @bob
    patch public_holiday_path(@public_holiday), params: { public_holiday: { active: @public_holiday.active, date: @public_holiday.date, description: "new description" } }
    assert_redirected_to public_holidays_path 
    @public_holiday.reload
    assert_equal "new description", @public_holiday.description
  end

  test "should not update public_holiday not admin" do
    sign_in @sarah
    patch public_holiday_path(@public_holiday), params: { public_holiday: { active: @public_holiday.active, date: @public_holiday.date, description: "new description" } }
    assert_redirected_to root_path
    @public_holiday.reload
    assert_not_equal "new description", @public_holiday.description
  end
end
