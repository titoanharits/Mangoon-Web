require "application_system_test_case"

class InteriorAndLandscapesTest < ApplicationSystemTestCase
  setup do
    @interior_and_landscape = interior_and_landscapes(:one)
  end

  test "visiting the index" do
    visit interior_and_landscapes_url
    assert_selector "h1", text: "Interior And Landscapes"
  end

  test "creating a Interior and landscape" do
    visit interior_and_landscapes_url
    click_on "New Interior And Landscape"

    click_on "Create Interior and landscape"

    assert_text "Interior and landscape was successfully created"
    click_on "Back"
  end

  test "updating a Interior and landscape" do
    visit interior_and_landscapes_url
    click_on "Edit", match: :first

    click_on "Update Interior and landscape"

    assert_text "Interior and landscape was successfully updated"
    click_on "Back"
  end

  test "destroying a Interior and landscape" do
    visit interior_and_landscapes_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "Interior and landscape was successfully destroyed"
  end
end
