module Clients
  class UpdateCartItemQuantity < BaseUseCase
    object :cart_item, class: CartItem
    integer :quantity

    validates :cart_item, presence: true
    validates :quantity, presence: true, numericality: { greater_than: 0 }

    validate :too_much_quantity

    def execute
      new_quantity = cart_item.quantity - quantity
      if new_quantity.zero?
        cart_item.destroy!
      else
        cart_item.update!(quantity: new_quantity)
      end
      cart_item.cart
    end

    private

    def too_much_quantity
      return if cart_item.quantity >= quantity

      errors.add(:quantity, :too_high)
    end

  end
end
