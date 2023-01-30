require "test_helper"

class CanopyAndFenceCategoriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @canopy_and_fence_category = canopy_and_fence_categories(:one)
  end

  test "should get index" do
    get canopy_and_fence_categories_url
    assert_response :success
  end

  test "should get new" do
    get new_canopy_and_fence_category_url
    assert_response :success
  end

  test "should create canopy_and_fence_category" do
    assert_difference('CanopyAndFenceCategory.count') do
      post canopy_and_fence_categories_url, params: { canopy_and_fence_category: {  } }
    end

    assert_redirected_to canopy_and_fence_category_url(CanopyAndFenceCategory.last)
  end

  test "should show canopy_and_fence_category" do
    get canopy_and_fence_category_url(@canopy_and_fence_category)
    assert_response :success
  end

  test "should get edit" do
    get edit_canopy_and_fence_category_url(@canopy_and_fence_category)
    assert_response :success
  end

  test "should update canopy_and_fence_category" do
    patch canopy_and_fence_category_url(@canopy_and_fence_category), params: { canopy_and_fence_category: {  } }
    assert_redirected_to canopy_and_fence_category_url(@canopy_and_fence_category)
  end

  test "should destroy canopy_and_fence_category" do
    assert_difference('CanopyAndFenceCategory.count', -1) do
      delete canopy_and_fence_category_url(@canopy_and_fence_category)
    end

    assert_redirected_to canopy_and_fence_categories_url
  end
end
