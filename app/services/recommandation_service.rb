class RecommandationService
    def initialize(cart_id, product_id)
        @cart_id = cart_id
        @product_id = product_id
    end

    def perform
        cart = Cart.find(@cart_id)
        product = Product.find(@product_id)

        recommended_products = ServiceA.new.perform

        # Turbo Stream to send the recommended products to the user
    end
end