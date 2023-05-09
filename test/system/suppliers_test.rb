require "application_system_test_case"

class SuppliersTest < ApplicationSystemTestCase
  setup do
    @supplier = suppliers(:one)
    @user = users(:bob)
    sign_in @user    
  end

  test "visiting the index" do
    visit suppliers_path
    assert_selector "h1", text: "Suppliers"
  end

  test "should create supplier" do
    visit suppliers_path
    click_on "New"

    check "Active" if @supplier.active
    fill_in "Address", with: @supplier.address
    fill_in "Name", with: "Nice New Description"
    fill_in "Post Code", with: @supplier.post_code
    click_on "Save"

    assert_current_path suppliers_path
  end

  test "should update Supplier" do
    visit suppliers_path
    click_on "Edit", match: :first

    check "Active" if @supplier.active
    fill_in "Address", with: @supplier.address
    fill_in "Name", with: "Update Description"
    fill_in "Post Code", with: @supplier.post_code
    click_on "Save"

    assert_current_path suppliers_path
  end
end
