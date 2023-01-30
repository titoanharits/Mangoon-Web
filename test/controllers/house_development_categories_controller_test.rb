require "test_helper"

class HouseDevelopmentCategoriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @house_development_category = house_development_categories(:one)
  end

  test "should get index" do
    get house_development_categories_url
    assert_response :success
  end

  test "should get new" do
    get new_house_development_category_url
    assert_response :success
  end

  test "should create house_development_category" do
    assert_difference('HouseDevelopmentCategory.count') do
      post house_development_categories_url, params: { house_development_category: {  } }
    end

    assert_redirected_to house_development_category_url(HouseDevelopmentCategory.last)
  end

  test "should show house_development_category" do
    get house_development_category_url(@house_development_category)
    assert_response :success
  end

  test "should get edit" do
    get edit_house_development_category_url(@house_development_category)
    assert_response :success
  end

  test "should update house_development_category" do
    patch house_development_category_url(@house_development_category), params: { house_development_category: {  } }
    assert_redirected_to house_development_category_url(@house_development_category)
  end

  test "should destroy house_development_category" do
    assert_difference('HouseDevelopmentCategory.count', -1) do
      delete house_development_category_url(@house_development_category)
    end

    assert_redirected_to house_development_categories_url
  end
end
