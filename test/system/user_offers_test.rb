require "application_system_test_case"

class UserOffersTest < ApplicationSystemTestCase
  setup do
    @user_offer = user_offers(:one)
  end

  test "visiting the index" do
    visit user_offers_url
    assert_selector "h1", text: "User Offers"
  end

  test "creating a User offer" do
    visit user_offers_url
    click_on "New User Offer"

    click_on "Create User offer"

    assert_text "User offer was successfully created"
    click_on "Back"
  end

  test "updating a User offer" do
    visit user_offers_url
    click_on "Edit", match: :first

    click_on "Update User offer"

    assert_text "User offer was successfully updated"
    click_on "Back"
  end

  test "destroying a User offer" do
    visit user_offers_url
    page.accept_confirm do
      click_on "Destroy", match: :first
    end

    assert_text "User offer was successfully destroyed"
  end
end
