require "test_helper"

class CafesControllerTest < ActionDispatch::IntegrationTest
  test "should get map" do
    get cafes_map_url
    assert_response :success
  end

  test "should get index" do
    get cafes_index_url
    assert_response :success
  end

  test "should get show" do
    get cafes_show_url
    assert_response :success
  end

  test "should get my_map" do
    get cafes_my_map_url
    assert_response :success
  end
end
