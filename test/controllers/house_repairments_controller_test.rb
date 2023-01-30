require "test_helper"

class HouseRepairmentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @house_repairment = house_repairments(:one)
  end

  test "should get index" do
    get house_repairments_url
    assert_response :success
  end

  test "should get new" do
    get new_house_repairment_url
    assert_response :success
  end

  test "should create house_repairment" do
    assert_difference('HouseRepairment.count') do
      post house_repairments_url, params: { house_repairment: {  } }
    end

    assert_redirected_to house_repairment_url(HouseRepairment.last)
  end

  test "should show house_repairment" do
    get house_repairment_url(@house_repairment)
    assert_response :success
  end

  test "should get edit" do
    get edit_house_repairment_url(@house_repairment)
    assert_response :success
  end

  test "should update house_repairment" do
    patch house_repairment_url(@house_repairment), params: { house_repairment: {  } }
    assert_redirected_to house_repairment_url(@house_repairment)
  end

  test "should destroy house_repairment" do
    assert_difference('HouseRepairment.count', -1) do
      delete house_repairment_url(@house_repairment)
    end

    assert_redirected_to house_repairments_url
  end
end
