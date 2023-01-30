require "test_helper"

class CanopyAndFencesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @canopy_and_fence = canopy_and_fences(:one)
  end

  test "should get index" do
    get canopy_and_fences_url
    assert_response :success
  end

  test "should get new" do
    get new_canopy_and_fence_url
    assert_response :success
  end

  test "should create canopy_and_fence" do
    assert_difference('CanopyAndFence.count') do
      post canopy_and_fences_url, params: { canopy_and_fence: {  } }
    end

    assert_redirected_to canopy_and_fence_url(CanopyAndFence.last)
  end

  test "should show canopy_and_fence" do
    get canopy_and_fence_url(@canopy_and_fence)
    assert_response :success
  end

  test "should get edit" do
    get edit_canopy_and_fence_url(@canopy_and_fence)
    assert_response :success
  end

  test "should update canopy_and_fence" do
    patch canopy_and_fence_url(@canopy_and_fence), params: { canopy_and_fence: {  } }
    assert_redirected_to canopy_and_fence_url(@canopy_and_fence)
  end

  test "should destroy canopy_and_fence" do
    assert_difference('CanopyAndFence.count', -1) do
      delete canopy_and_fence_url(@canopy_and_fence)
    end

    assert_redirected_to canopy_and_fences_url
  end
end
