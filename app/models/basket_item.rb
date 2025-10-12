class BasketItem
  attr_reader :product
  attr_accessor :quantity

  def initialize(product:, quantity: 0)
    @product = product
    @quantity = quantity
  end
  delegate :unit_price, :code, to: :product

  def code?(product_code)
    product.code == product_code
  end

  def total
    unit_price * quantity
  end
end
