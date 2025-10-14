class ProductOffer
  def initialize(discounted_product_code:, minimum_amount:, discount:)
    @discounted_product_code = discounted_product_code
    @minimum_amount = minimum_amount
    @discount = discount
  end

  def applies_to?(product_code)
    discounted_product_code == product_code
  end

  ## Compute the discount to make on an item.
  # The argument should expose 2 methods
  # quantity & price
  def compute_discount(item)
    (item.quantity / 2 * discount * item.unit_price).round(2)
  end

  private

  attr_reader :discounted_product_code, :minimum_amount, :discount, :rule

end
