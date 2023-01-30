require "application_system_test_case"

class HouseRepairmentsTest < ApplicationSystemTestCase
  setup do
    @house_repairment = house_repairments(:one)
  end

  test "visiting the index" do
    visit house_repairments_url
    assert_selector "h1", text: "House Repairments"
  end

  test "creating a House repairment" do
    visit house_repairments_url
    click_on "New House Repairment"

    click_on "Create House repairment"

    assert_text "House repairment was successfully created"
    click_on "Back"
  end

  test "updating a House repairment" do
    visit house_repairments_url
    click_on "Edit", match: :first

    click_on "Update House repairment"

    assert_text "House repairment was successfully updated"
    click_on "Back"
  end

  test "destroying a House repairment" do
    visit house_repairments_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "House repairment was successfully destroyed"
  end
end
