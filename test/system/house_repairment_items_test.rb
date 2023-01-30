require "application_system_test_case"

class HouseRepairmentsItemsTest < ApplicationSystemTestCase
  setup do
    @house_repairments_item = house_repairments_items(:one)
  end

  test "visiting the index" do
    visit house_repairments_items_url
    assert_selector "h1", text: "House Repairments Items"
  end

  test "creating a House repairments item" do
    visit house_repairments_items_url
    click_on "New House Repairments Item"

    click_on "Create House repairments item"

    assert_text "House repairments item was successfully created"
    click_on "Back"
  end

  test "updating a House repairments item" do
    visit house_repairments_items_url
    click_on "Edit", match: :first

    click_on "Update House repairments item"

    assert_text "House repairments item was successfully updated"
    click_on "Back"
  end

  test "destroying a House repairments item" do
    visit house_repairments_items_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "House repairments item was successfully destroyed"
  end
end
