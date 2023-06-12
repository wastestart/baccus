require "application_system_test_case"

class EmployeesTest < ApplicationSystemTestCase
  setup do
    @employee = employees(:one)
    @user = users(:bob)
    sign_in @user   
    
    @employee.employee_extra_entitlements.delete_all
    Flipper.enable :holiday_functionality
  end

  test "visiting the index" do
    visit employees_path
    assert_selector "h1", text: "Employees"
  end

  test "should create employee" do
    visit employees_path
    click_on "New"

    check "Active" if @employee.active
    check "Agency" if @employee.agency
    fill_in "Email", with: "lindsay@test.com"
    select "MyString1", from: "Employee Role"
    fill_in "Name", with: "Lindsay Lancellotti"
    select "MyString1", from: "Default Location"
    fill_in "Mobile No.", with: @employee.mobile_no
    fill_in "Payroll No.", with: @employee.payroll_no
    fill_in "Tel No.", with: @employee.tel_no
    fill_in "Default Hours", with: 7.5   
    fill_in "Monthly Bonus", with: 129.44
    fill_in "Employment Start", with: "2021-01-01"
    click_on "Save"

    assert_current_path employees_path
  end

  test "should update Employee" do
    visit employee_path(@employee)
    click_on "Edit", match: :first

    check "Agency"
    fill_in "Name", with: "Jack Reacher"
    fill_in "Email", with: "jaclreacher@example.com"
    fill_in "Payroll No.", with: "E23333"
    click_on "Save"

    assert_current_path employee_path(@employee)
    assert_selector "h1", text: "Jack Reacher (E23333)"
    assert_selector "span", text: "Agency"
  end

  test "should update employee entitlement" do
    visit employee_path(@employee)
    click_on "Holiday Entitlement"
    click_on "edit_contract_entitlement", match: :first

    fill_in "Contract holiday days", with: 25.5
    click_on "Add"
    select "Reason 1", from: "Reason"
    # days should be set to 3.5 from default
    fill_in "Notes", with: "Test"
    click_on "Save"
    assert_current_path employee_path(@employee, params: {tab: "holidays"})

    assert_selector "p", text: "29"
    assert_selector "span", text: "includes 3.5 extra days."
  end

  test "should not see holiday entitlements if employee is agency" do
    @employee.update(agency: true)
    visit employee_path(@employee)
    assert_no_selector "a", text: "Holiday Entitlement"

    @employee.update(agency: false)
    visit employee_path(@employee)
    assert_selector "a", text: "Holiday Entitlement"
  end
end
