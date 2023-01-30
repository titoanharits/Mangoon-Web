require "application_system_test_case"

class ArchitectureDesignCategoriesTest < ApplicationSystemTestCase
  setup do
    @architecture_design_category = architecture_design_categories(:one)
  end

  test "visiting the index" do
    visit architecture_design_categories_url
    assert_selector "h1", text: "Architecture Design Categories"
  end

  test "creating a Architecture design category" do
    visit architecture_design_categories_url
    click_on "New Architecture Design Category"

    click_on "Create Architecture design category"

    assert_text "Architecture design category was successfully created"
    click_on "Back"
  end

  test "updating a Architecture design category" do
    visit architecture_design_categories_url
    click_on "Edit", match: :first

    click_on "Update Architecture design category"

    assert_text "Architecture design category was successfully updated"
    click_on "Back"
  end

  test "destroying a Architecture design category" do
    visit architecture_design_categories_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "Architecture design category was successfully destroyed"
  end
end
