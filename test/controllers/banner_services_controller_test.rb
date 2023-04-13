require "test_helper"

class BannerServicesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @banner_service = banner_services(:one)
  end

  test "should get index" do
    get banner_services_url
    assert_response :success
  end

  test "should get new" do
    get new_banner_service_url
    assert_response :success
  end

  test "should create banner_service" do
    assert_difference('BannerService.count') do
      post banner_services_url, params: { banner_service: {  } }
    end

    assert_redirected_to banner_service_url(BannerService.last)
  end

  test "should show banner_service" do
    get banner_service_url(@banner_service)
    assert_response :success
  end

  test "should get edit" do
    get edit_banner_service_url(@banner_service)
    assert_response :success
  end

  test "should update banner_service" do
    patch banner_service_url(@banner_service), params: { banner_service: {  } }
    assert_redirected_to banner_service_url(@banner_service)
  end

  test "should destroy banner_service" do
    assert_difference('BannerService.count', -1) do
      delete banner_service_url(@banner_service)
    end

    assert_redirected_to banner_services_url
  end
end
