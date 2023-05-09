require "application_system_test_case"

class EmployeeRolesTest < ApplicationSystemTestCase
  setup do
    @employee_role = employee_roles(:one)
    @user = users(:bob)
    sign_in @user        
  end

  test "visiting the index" do
    visit employee_roles_path
    assert_selector "h1", text: "Employee Roles"
  end

  test "should create employee role" do
    visit employee_roles_path

    fill_in "Description", with: "new role"
    click_on "Create Employee role"
  end

  test "should update Employee role" do
    visit employee_roles_path
    click_on "MyString1", match: :first

    fill_in "Description", with: "New Description", match: :first
    click_on "Update Employee role"
  end
end
