require "application_system_test_case"

class CanopyAndFenceCategoriesTest < ApplicationSystemTestCase
  setup do
    @canopy_and_fence_category = canopy_and_fence_categories(:one)
  end

  test "visiting the index" do
    visit canopy_and_fence_categories_url
    assert_selector "h1", text: "Canopy And Fence Categories"
  end

  test "creating a Canopy and fence category" do
    visit canopy_and_fence_categories_url
    click_on "New Canopy And Fence Category"

    click_on "Create Canopy and fence category"

    assert_text "Canopy and fence category was successfully created"
    click_on "Back"
  end

  test "updating a Canopy and fence category" do
    visit canopy_and_fence_categories_url
    click_on "Edit", match: :first

    click_on "Update Canopy and fence category"

    assert_text "Canopy and fence category was successfully updated"
    click_on "Back"
  end

  test "destroying a Canopy and fence category" do
    visit canopy_and_fence_categories_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "Canopy and fence category was successfully destroyed"
  end
end
