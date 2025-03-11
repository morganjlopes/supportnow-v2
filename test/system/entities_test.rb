require "application_system_test_case"

class EntitiesTest < ApplicationSystemTestCase
  setup do
    @entity = entities(:one)
  end

  test "visiting the index" do
    visit entities_url
    assert_selector "h1", text: "Entities"
  end

  test "should create entity" do
    visit entities_url
    click_on "New entity"

    fill_in "Contact email", with: @entity.contact_email
    fill_in "Contact phone", with: @entity.contact_phone
    fill_in "Employee count", with: @entity.employee_count
    fill_in "Name", with: @entity.name
    fill_in "Parent", with: @entity.parent_id
    fill_in "Slug", with: @entity.slug
    fill_in "Uuid", with: @entity.uuid
    fill_in "Website url", with: @entity.website_url
    click_on "Create Entity"

    assert_text "Entity was successfully created"
    click_on "Back"
  end

  test "should update Entity" do
    visit entity_url(@entity)
    click_on "Edit this entity", match: :first

    fill_in "Contact email", with: @entity.contact_email
    fill_in "Contact phone", with: @entity.contact_phone
    fill_in "Employee count", with: @entity.employee_count
    fill_in "Name", with: @entity.name
    fill_in "Parent", with: @entity.parent_id
    fill_in "Slug", with: @entity.slug
    fill_in "Uuid", with: @entity.uuid
    fill_in "Website url", with: @entity.website_url
    click_on "Update Entity"

    assert_text "Entity was successfully updated"
    click_on "Back"
  end

  test "should destroy Entity" do
    visit entity_url(@entity)
    click_on "Destroy this entity", match: :first

    assert_text "Entity was successfully destroyed"
  end
end
