require "test_helper"

class SuppliersControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @supplier = suppliers(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @bob
    get suppliers_path
    assert_response :success
  end

  test "should not get index not admin" do
    sign_in @sarah
    get suppliers_path
    assert_redirected_to root_path
  end


  test "should not get index" do
    get suppliers_path
    assert_redirected_to new_user_session_path
  end  

  test "should get new" do
    sign_in @bob
    get new_supplier_path
    assert_response :success
  end

  test "should create supplier" do
    sign_in @bob
    assert_difference("Supplier.count") do
      post suppliers_url, params: { supplier: { active: @supplier.active, address: @supplier.address, name: @supplier.name, post_code: @supplier.post_code, tel_no: @supplier.tel_no } }
    end

    assert_redirected_to suppliers_path
  end

  test "should not create supplier invalid" do
    sign_in @bob
    assert_no_difference("Supplier.count") do
      post suppliers_url, params: { supplier: { active: @supplier.active, address: @supplier.address, name: nil, post_code: @supplier.post_code, tel_no: @supplier.tel_no } }
    end

    assert_template :new
  end  

  test "should not create supplier" do
    sign_in @sarah
    assert_no_difference("Supplier.count") do
      post suppliers_url, params: { supplier: { active: @supplier.active, address: @supplier.address, name: @supplier.name, post_code: @supplier.post_code, tel_no: @supplier.tel_no } }
    end

    assert_redirected_to root_path
  end  

  test "should get edit" do
    sign_in @bob    
    get edit_supplier_path(@supplier)
    assert_response :success
  end

  test "should update supplier" do
    sign_in @bob
    old_active = @supplier.active
    patch supplier_url(@supplier), params: { supplier: { active: !@supplier.active, address: "new address", name: "new name", post_code: "new post", tel_no: "new tel" } }
    assert_redirected_to suppliers_path
    @supplier.reload
    assert_not_equal old_active, @supplier.active
    assert_equal "new address", @supplier.address
    assert_equal "new name", @supplier.name
    assert_equal "new post", @supplier.post_code
    assert_equal "new tel", @supplier.tel_no    
  end
end
