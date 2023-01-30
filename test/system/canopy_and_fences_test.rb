require "application_system_test_case"

class CanopyAndFencesTest < ApplicationSystemTestCase
  setup do
    @canopy_and_fence = canopy_and_fences(:one)
  end

  test "visiting the index" do
    visit canopy_and_fences_url
    assert_selector "h1", text: "Canopy And Fences"
  end

  test "creating a Canopy and fence" do
    visit canopy_and_fences_url
    click_on "New Canopy And Fence"

    click_on "Create Canopy and fence"

    assert_text "Canopy and fence was successfully created"
    click_on "Back"
  end

  test "updating a Canopy and fence" do
    visit canopy_and_fences_url
    click_on "Edit", match: :first

    click_on "Update Canopy and fence"

    assert_text "Canopy and fence was successfully updated"
    click_on "Back"
  end

  test "destroying a Canopy and fence" do
    visit canopy_and_fences_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "Canopy and fence was successfully destroyed"
  end
end
