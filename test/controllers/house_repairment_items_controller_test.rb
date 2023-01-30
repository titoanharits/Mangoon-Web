require "test_helper"

class HouseRepairmentsItemsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @house_repairments_item = house_repairments_items(:one)
  end

  test "should get index" do
    get house_repairments_items_url
    assert_response :success
  end

  test "should get new" do
    get new_house_repairments_item_url
    assert_response :success
  end

  test "should create house_repairments_item" do
    assert_difference('HouseRepairmentsItem.count') do
      post house_repairments_items_url, params: { house_repairments_item: {  } }
    end

    assert_redirected_to house_repairments_item_url(HouseRepairmentsItem.last)
  end

  test "should show house_repairments_item" do
    get house_repairments_item_url(@house_repairments_item)
    assert_response :success
  end

  test "should get edit" do
    get edit_house_repairments_item_url(@house_repairments_item)
    assert_response :success
  end

  test "should update house_repairments_item" do
    patch house_repairments_item_url(@house_repairments_item), params: { house_repairments_item: {  } }
    assert_redirected_to house_repairments_item_url(@house_repairments_item)
  end

  test "should destroy house_repairments_item" do
    assert_difference('HouseRepairmentsItem.count', -1) do
      delete house_repairments_item_url(@house_repairments_item)
    end

    assert_redirected_to house_repairments_items_url
  end
end
