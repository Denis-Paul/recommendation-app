require "test_helper"

class CartsItemControllerTest < ActionDispatch::IntegrationTest
  test "should get create" do
    get carts_item_create_url
    assert_response :success
  end
end
