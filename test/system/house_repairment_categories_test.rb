require "application_system_test_case"

class HouseRepairmentCategoriesTest < ApplicationSystemTestCase
  setup do
    @house_repairment_category = house_repairment_categories(:one)
  end

  test "visiting the index" do
    visit house_repairment_categories_url
    assert_selector "h1", text: "House Repairment Categories"
  end

  test "creating a House repairment category" do
    visit house_repairment_categories_url
    click_on "New House Repairment Category"

    click_on "Create House repairment category"

    assert_text "House repairment category was successfully created"
    click_on "Back"
  end

  test "updating a House repairment category" do
    visit house_repairment_categories_url
    click_on "Edit", match: :first

    click_on "Update House repairment category"

    assert_text "House repairment category was successfully updated"
    click_on "Back"
  end

  test "destroying a House repairment category" do
    visit house_repairment_categories_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "House repairment category was successfully destroyed"
  end
end
