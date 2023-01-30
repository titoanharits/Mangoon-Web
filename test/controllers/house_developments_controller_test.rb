require "test_helper"

class HouseDevelopmentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @house_development = house_developments(:one)
  end

  test "should get index" do
    get house_developments_url
    assert_response :success
  end

  test "should get new" do
    get new_house_development_url
    assert_response :success
  end

  test "should create house_development" do
    assert_difference('HouseDevelopment.count') do
      post house_developments_url, params: { house_development: {  } }
    end

    assert_redirected_to house_development_url(HouseDevelopment.last)
  end

  test "should show house_development" do
    get house_development_url(@house_development)
    assert_response :success
  end

  test "should get edit" do
    get edit_house_development_url(@house_development)
    assert_response :success
  end

  test "should update house_development" do
    patch house_development_url(@house_development), params: { house_development: {  } }
    assert_redirected_to house_development_url(@house_development)
  end

  test "should destroy house_development" do
    assert_difference('HouseDevelopment.count', -1) do
      delete house_development_url(@house_development)
    end

    assert_redirected_to house_developments_url
  end
end
