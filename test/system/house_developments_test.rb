require "application_system_test_case"

class HouseDevelopmentsTest < ApplicationSystemTestCase
  setup do
    @house_development = house_developments(:one)
  end

  test "visiting the index" do
    visit house_developments_url
    assert_selector "h1", text: "House Developments"
  end

  test "creating a House development" do
    visit house_developments_url
    click_on "New House Development"

    click_on "Create House development"

    assert_text "House development was successfully created"
    click_on "Back"
  end

  test "updating a House development" do
    visit house_developments_url
    click_on "Edit", match: :first

    click_on "Update House development"

    assert_text "House development was successfully updated"
    click_on "Back"
  end

  test "destroying a House development" do
    visit house_developments_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "House development was successfully destroyed"
  end
end
