require "application_system_test_case"

class HouseDevelopmentCategoriesTest < ApplicationSystemTestCase
  setup do
    @house_development_category = house_development_categories(:one)
  end

  test "visiting the index" do
    visit house_development_categories_url
    assert_selector "h1", text: "House Development Categories"
  end

  test "creating a House development category" do
    visit house_development_categories_url
    click_on "New House Development Category"

    click_on "Create House development category"

    assert_text "House development category was successfully created"
    click_on "Back"
  end

  test "updating a House development category" do
    visit house_development_categories_url
    click_on "Edit", match: :first

    click_on "Update House development category"

    assert_text "House development category was successfully updated"
    click_on "Back"
  end

  test "destroying a House development category" do
    visit house_development_categories_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "House development category was successfully destroyed"
  end
end
