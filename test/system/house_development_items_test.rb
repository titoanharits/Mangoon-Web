require "application_system_test_case"

class HouseDevelopmentItemsTest < ApplicationSystemTestCase
  setup do
    @house_development_item = house_development_items(:one)
  end

  test "visiting the index" do
    visit house_development_items_url
    assert_selector "h1", text: "House Development Items"
  end

  test "creating a House development item" do
    visit house_development_items_url
    click_on "New House Development Item"

    click_on "Create House development item"

    assert_text "House development item was successfully created"
    click_on "Back"
  end

  test "updating a House development item" do
    visit house_development_items_url
    click_on "Edit", match: :first

    click_on "Update House development item"

    assert_text "House development item was successfully updated"
    click_on "Back"
  end

  test "destroying a House development item" do
    visit house_development_items_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "House development item was successfully destroyed"
  end
end
