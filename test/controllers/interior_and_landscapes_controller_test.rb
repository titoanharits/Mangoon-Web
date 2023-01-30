require "test_helper"

class InteriorAndLandscapesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @interior_and_landscape = interior_and_landscapes(:one)
  end

  test "should get index" do
    get interior_and_landscapes_url
    assert_response :success
  end

  test "should get new" do
    get new_interior_and_landscape_url
    assert_response :success
  end

  test "should create interior_and_landscape" do
    assert_difference('InteriorAndLandscape.count') do
      post interior_and_landscapes_url, params: { interior_and_landscape: {  } }
    end

    assert_redirected_to interior_and_landscape_url(InteriorAndLandscape.last)
  end

  test "should show interior_and_landscape" do
    get interior_and_landscape_url(@interior_and_landscape)
    assert_response :success
  end

  test "should get edit" do
    get edit_interior_and_landscape_url(@interior_and_landscape)
    assert_response :success
  end

  test "should update interior_and_landscape" do
    patch interior_and_landscape_url(@interior_and_landscape), params: { interior_and_landscape: {  } }
    assert_redirected_to interior_and_landscape_url(@interior_and_landscape)
  end

  test "should destroy interior_and_landscape" do
    assert_difference('InteriorAndLandscape.count', -1) do
      delete interior_and_landscape_url(@interior_and_landscape)
    end

    assert_redirected_to interior_and_landscapes_url
  end
end
