require "test_helper"

class OrganisationsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @organisation = organisations(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
    @duty_type = duty_types(:one)
    @employee_role = employee_roles(:one)
    @employee_role_two = employee_roles(:two)
    @employee_role_three = employee_roles(:three)
    @duty_type_two = duty_types(:two)
  end

  test "should get edit" do
    sign_in @bob
    get edit_organisation_path(@organisation)
    assert_response :success
  end

  test "should not get edit" do
    get edit_organisation_path(@organisation)
    assert_redirected_to new_user_session_path
  end

  test "should not get edit not admin" do
    sign_in @sarah
    get edit_organisation_path(@organisation)
    assert_redirected_to root_path
  end

  test "should update organisation" do
    sign_in @bob
    @organisation.update(driver_employee_role_id: nil, helper_employee_role_id: nil, working_duty_type_id: nil, default_break_minutes: nil)
    patch organisation_url(@organisation), params: {organisation: {name: "New Name",
                                                                   driver_employee_role_id: @employee_role.id,
                                                                   helper_employee_role_id: @employee_role_two.id,
                                                                   working_duty_type_id: @duty_type.id,
                                                                   trainee_employee_role_id: @employee_role_three.id,
                                                                   trainee_duty_type_id: @duty_type_two.id,
                                                                   default_break_minutes: 30,
                                                                   refresh_interval: 3000}}
    assert_redirected_to calendar_index_path
    @organisation.reload
    assert_equal "New Name", @organisation.name
    assert_equal @employee_role.id, @organisation.driver_employee_role_id, "Driver role set"
    assert_equal @employee_role_two.id, @organisation.helper_employee_role_id, "Helper role set"
    assert_equal @duty_type.id, @organisation.working_duty_type_id, "Duty type set"
    assert_equal 30, @organisation.default_break_minutes, "Default break set"
    assert_equal @employee_role_three.id, @organisation.trainee_employee_role_id, "Trainee role set"
    assert_equal @duty_type_two.id, @organisation.trainee_duty_type_id, "Trainee duty type set"
    assert_equal 3000, @organisation.refresh_interval, "Refresh interval set"
  end

  test "should not update organisation invalid input" do
    sign_in @bob
    patch organisation_url(@organisation), params: {organisation: {name: ""}}
    @organisation.reload
    assert_equal "MyOrganisation", @organisation.name
    assert_template :edit
  end

  test "should not update organisation not admin" do
    sign_in @sarah
    patch organisation_url(@organisation), params: {organisation: {name: "New Name"}}
    assert_redirected_to root_path
    @organisation.reload
    assert_equal "MyOrganisation", @organisation.name
  end
end
