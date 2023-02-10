require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @bob = users(:bob)
    @sarah = users(:sarah)
  end 

  test "should get index" do
    sign_in @bob
    get users_path
    assert_response :success
  end

  test "should not get index - not signed in" do
    get users_path
    assert_response :redirect
  end

  test "should not get index - not admin" do
    sign_in @sarah
    get users_path
    assert_response :redirect
  end

  test "should not be able to log in if not active" do
    @bob.active = false
    @bob.save

    sign_in @bob
    assert_nil response
  end 

  test "should not be able to create an account if active user" do
    get new_user_registration_path
    assert_response :redirect
    assert_redirected_to new_user_session_path
  end

  test "should not be able to create an account no active users" do
    User.update_all(active: false)
    get new_user_registration_path
    assert_response :success
  end

  test "should not create user if active user" do
    assert_no_difference('User.count') do
      post user_registration_path, params: { user: {name: "Josey Wales", email: "test@example.com", password: "password", password_confirmation: "password" } }
    end
    assert_response :redirect
    assert_redirected_to new_user_session_path
  end

  test "should create user if active user" do
    User.update_all(active: false)
    assert_difference('User.count') do
      post user_registration_path, params: { user: {name: "Josey Wales", email: "test@example.com", password: "password", password_confirmation: "password" } }
    end
    assert_redirected_to root_path
  end

  test "should update user to admin and remove admin" do
    sign_in @bob
    patch user_path(@sarah), params: {  user: { admin: true } }
    assert_redirected_to users_path
    assert @sarah.reload.admin?
    patch user_path(@sarah), params: {  user: { admin: false } }
    assert_redirected_to users_path   
    assert_not @sarah.reload.admin?     
  end

  test "should update user to not active and make active" do
    sign_in @bob
    patch user_path(@sarah), params: {  user: { active: false } }
    assert_redirected_to users_path
    assert_not @sarah.reload.active?
    patch user_path(@sarah), params: {  user: { active: true } }
    assert_redirected_to users_path   
    assert @sarah.reload.active?     
  end  

  test "should not update user to admin" do
    sign_in @sarah
    patch user_path(@sarah), params: {  user: { admin: true } }
    assert_redirected_to root_path
    assert_not @sarah.reload.admin?
  end

  test "should not update user to admin - not signed in " do
    patch user_path(@sarah), params: {  user: { admin: true } }
    assert_redirected_to new_user_session_path
    assert_not @sarah.reload.admin?
  end
end
