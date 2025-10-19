class CartItemsController < ApplicationController
  def create
    @cart = Cart.find(params[:cart_id])
    @product = Product.find(params[:product_id])
    # @cart_item = @cart.cart_items.new(product: @product, quantity: params[:quantity])

    RecommandationJob.perform_later(@cart.id, @product.id)

    if @cart_item.save # TODO: send the recommended products
      redirect_to @cart, notice: 'Product added to cart successfully.'
    else
      redirect_to @cart, alert: 'Failed to add product to cart.'
    end
  end

  private

  def cart_items
    # params.require(:cart_item).permit(:product_id, :quantity)
  end
end
