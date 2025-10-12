module Clients
  class AddCartItem < BaseUseCase

    object :product, class: Product
    object :cart, class: Cart, default: -> { Cart.build }
    integer :quantity, default: 1

    def execute
      cart_item = cart.cart_items.find_or_initialize_by(product:)
      cart_item.quantity += quantity
      cart_item.save!
      cart
    end

  end
end
