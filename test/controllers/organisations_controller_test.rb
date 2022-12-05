require "test_helper"

class OrganisationsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @organisation = organisations(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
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
    patch organisation_url(@organisation), params: { organisation: { name: "New Name" } }
    assert_redirected_to dashboards_path
  end

  test "should not update organisation invalid input" do
    sign_in @bob
    patch organisation_url(@organisation), params: { organisation: { name: "" } }
    @organisation.reload
    assert_equal "MyOrganisation", @organisation.name
    assert_template :edit
  end

  test "should not update organisation not admin" do
    sign_in @sarah
    patch organisation_url(@organisation), params: { organisation: { name: "New Name" } }
    assert_redirected_to root_path
    @organisation.reload
    assert_equal "MyOrganisation", @organisation.name    
  end  
end
