class BasketItem

  attr_reader :product, :quantity
  def initialize(product:, quantity: 0)
    @product = product
    @quantity = quantity
  end
  delegate :price, :code, to: :product

  def code?(product_code)
    product.code == product_code
  end

end
