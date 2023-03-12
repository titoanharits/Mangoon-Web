require "test_helper"

class UserOffersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user_offer = user_offers(:one)
  end

  test "should get index" do
    get user_offers_url
    assert_response :success
  end

  test "should get new" do
    get new_user_offer_url
    assert_response :success
  end

  test "should create user_offer" do
    assert_difference('UserOffer.count') do
      post user_offers_url, params: { user_offer: {  } }
    end

    assert_redirected_to user_offer_url(UserOffer.last)
  end

  test "should show user_offer" do
    get user_offer_url(@user_offer)
    assert_response :success
  end

  test "should get edit" do
    get edit_user_offer_url(@user_offer)
    assert_response :success
  end

  test "should update user_offer" do
    patch user_offer_url(@user_offer), params: { user_offer: {  } }
    assert_redirected_to user_offer_url(@user_offer)
  end

  test "should destroy user_offer" do
    assert_difference('UserOffer.count', -1) do
      delete user_offer_url(@user_offer)
    end

    assert_redirected_to user_offers_url
  end
end
