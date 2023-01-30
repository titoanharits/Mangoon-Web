require "test_helper"

class HouseRepairmentCategoriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @house_repairment_category = house_repairment_categories(:one)
  end

  test "should get index" do
    get house_repairment_categories_url
    assert_response :success
  end

  test "should get new" do
    get new_house_repairment_category_url
    assert_response :success
  end

  test "should create house_repairment_category" do
    assert_difference('HouseRepairmentCategory.count') do
      post house_repairment_categories_url, params: { house_repairment_category: {  } }
    end

    assert_redirected_to house_repairment_category_url(HouseRepairmentCategory.last)
  end

  test "should show house_repairment_category" do
    get house_repairment_category_url(@house_repairment_category)
    assert_response :success
  end

  test "should get edit" do
    get edit_house_repairment_category_url(@house_repairment_category)
    assert_response :success
  end

  test "should update house_repairment_category" do
    patch house_repairment_category_url(@house_repairment_category), params: { house_repairment_category: {  } }
    assert_redirected_to house_repairment_category_url(@house_repairment_category)
  end

  test "should destroy house_repairment_category" do
    assert_difference('HouseRepairmentCategory.count', -1) do
      delete house_repairment_category_url(@house_repairment_category)
    end

    assert_redirected_to house_repairment_categories_url
  end
end
