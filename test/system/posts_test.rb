require "application_system_test_case"

class PostsTest < ApplicationSystemTestCase
  setup do
    @post = posts(:one)
  end

  test "visiting the index" do
    visit posts_url
    assert_selector "h1", text: "Posts"
  end

  test "should create post" do
    visit posts_url
    click_on "New post"

    check "Is pinned" if @post.is_pinned
    fill_in "Name", with: @post.name
    fill_in "Post type", with: @post.post_type
    fill_in "Published at", with: @post.published_at
    fill_in "Slug", with: @post.slug
    fill_in "Tags", with: @post.tags
    fill_in "Uuid", with: @post.uuid
    fill_in "Visibility", with: @post.visibility
    click_on "Create Post"

    assert_text "Post was successfully created"
    click_on "Back"
  end

  test "should update Post" do
    visit post_url(@post)
    click_on "Edit this post", match: :first

    check "Is pinned" if @post.is_pinned
    fill_in "Name", with: @post.name
    fill_in "Post type", with: @post.post_type
    fill_in "Published at", with: @post.published_at.to_s
    fill_in "Slug", with: @post.slug
    fill_in "Tags", with: @post.tags
    fill_in "Uuid", with: @post.uuid
    fill_in "Visibility", with: @post.visibility
    click_on "Update Post"

    assert_text "Post was successfully updated"
    click_on "Back"
  end

  test "should destroy Post" do
    visit post_url(@post)
    click_on "Destroy this post", match: :first

    assert_text "Post was successfully destroyed"
  end
end
