class ProductOffer
  def initialize(product_code:, engine:)
    @product_code = product_code
    @engine = engine
  end

  def applies_to?(product_code)
    self.product_code == product_code
  end

  ## Compute the discount to make on an item.
  # The argument should expose 2 methods
  # quantity & price
  def compute_discount(item)
    engine.compute(item.quantity, item.unit_price)
  end

  private

  attr_reader :product_code, :engine

end
