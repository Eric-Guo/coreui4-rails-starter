require "test_helper"

class UserPolicyTest < ActiveSupport::TestCase
  def test_scope
    user = users(:regular_user)

    assert_equal [user], UserPolicy::Scope.new(user, User).resolve.to_a
  end

  def test_sign_in_as
    target_user = users(:regular_user)

    assert UserPolicy.new(users(:admin_user), target_user).sign_in_as?
    assert_not UserPolicy.new(target_user, users(:admin_user)).sign_in_as?
  end
end
