require "test_helper"

class HouseDevelopmentItemsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @house_development_item = house_development_items(:one)
  end

  test "should get index" do
    get house_development_items_url
    assert_response :success
  end

  test "should get new" do
    get new_house_development_item_url
    assert_response :success
  end

  test "should create house_development_item" do
    assert_difference('HouseDevelopmentItem.count') do
      post house_development_items_url, params: { house_development_item: {  } }
    end

    assert_redirected_to house_development_item_url(HouseDevelopmentItem.last)
  end

  test "should show house_development_item" do
    get house_development_item_url(@house_development_item)
    assert_response :success
  end

  test "should get edit" do
    get edit_house_development_item_url(@house_development_item)
    assert_response :success
  end

  test "should update house_development_item" do
    patch house_development_item_url(@house_development_item), params: { house_development_item: {  } }
    assert_redirected_to house_development_item_url(@house_development_item)
  end

  test "should destroy house_development_item" do
    assert_difference('HouseDevelopmentItem.count', -1) do
      delete house_development_item_url(@house_development_item)
    end

    assert_redirected_to house_development_items_url
  end
end
