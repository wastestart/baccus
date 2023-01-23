require "test_helper"

class AuditVersionsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @bob = users(:bob)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @bob
    get audit_versions_path
    assert_response :success
  end

  test "should noy get index not admin" do
    sign_in @sarah
    get audit_versions_path
    assert_redirected_to root_path
  end  

  test "should noy get index not signed in" do
    get audit_versions_path
    assert_redirected_to new_user_session_path
  end   

  # test "should get show" do
  #   sign_in @bob    
  #   get audit_versions_show_path
  #   assert_response :success
  # end
end
