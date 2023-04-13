require "application_system_test_case"

class BannerServicesTest < ApplicationSystemTestCase
  setup do
    @banner_service = banner_services(:one)
  end

  test "visiting the index" do
    visit banner_services_url
    assert_selector "h1", text: "Banner Services"
  end

  test "creating a Banner service" do
    visit banner_services_url
    click_on "New Banner Service"

    click_on "Create Banner service"

    assert_text "Banner service was successfully created"
    click_on "Back"
  end

  test "updating a Banner service" do
    visit banner_services_url
    click_on "Edit", match: :first

    click_on "Update Banner service"

    assert_text "Banner service was successfully updated"
    click_on "Back"
  end

  test "destroying a Banner service" do
    visit banner_services_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "Banner service was successfully destroyed"
  end
end
