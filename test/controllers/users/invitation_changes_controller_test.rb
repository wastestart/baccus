require "test_helper"

class Users::InvitationChangesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @bob = users(:bob)
    @sarah = users(:sarah)
    @new_user = User.invite!(email: "jessica@example.com")
    @invitation_at = @new_user.invitation_created_at
  end

  test "should get send update" do
    sign_in @bob
    patch user_invitation_changes_path(@new_user)
    assert_redirected_to users_path
    assert_not_equal @invitation_at, @new_user.reload.invitation_created_at
  end

  test "should not send update if already accepted" do
    sign_in @bob
    patch user_invitation_changes_path(@sarah)
    assert_redirected_to users_path
    assert_nil @sarah.reload.invitation_created_at
  end

  test "should destroy unaccepted invitation" do
    sign_in @bob
    delete user_invitation_changes_path(@new_user)
    assert_redirected_to users_path
    assert_nil User.find_by(id: @new_user.id)
  end

  test "should not destroy accepted invitation" do
    sign_in @bob
    delete user_invitation_changes_path(@sarah)
    assert_redirected_to users_path
    assert_not_nil User.find_by(id: @sarah.id)
  end
end
