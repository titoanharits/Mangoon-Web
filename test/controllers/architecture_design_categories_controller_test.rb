require "test_helper"

class ArchitectureDesignCategoriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @architecture_design_category = architecture_design_categories(:one)
  end

  test "should get index" do
    get architecture_design_categories_url
    assert_response :success
  end

  test "should get new" do
    get new_architecture_design_category_url
    assert_response :success
  end

  test "should create architecture_design_category" do
    assert_difference('ArchitectureDesignCategory.count') do
      post architecture_design_categories_url, params: { architecture_design_category: {  } }
    end

    assert_redirected_to architecture_design_category_url(ArchitectureDesignCategory.last)
  end

  test "should show architecture_design_category" do
    get architecture_design_category_url(@architecture_design_category)
    assert_response :success
  end

  test "should get edit" do
    get edit_architecture_design_category_url(@architecture_design_category)
    assert_response :success
  end

  test "should update architecture_design_category" do
    patch architecture_design_category_url(@architecture_design_category), params: { architecture_design_category: {  } }
    assert_redirected_to architecture_design_category_url(@architecture_design_category)
  end

  test "should destroy architecture_design_category" do
    assert_difference('ArchitectureDesignCategory.count', -1) do
      delete architecture_design_category_url(@architecture_design_category)
    end

    assert_redirected_to architecture_design_categories_url
  end
end
