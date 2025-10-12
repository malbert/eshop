class ProductOffer

  def initialize(discounted_product_code:, minimum_amount:, discount:, rule: :next_item_reduced)
    @discounted_product_code = discounted_product_code
    @minimum_amount = minimum_amount
    @discount = discount
    @rule = rule
  end

  def applies_to?(product_code)
    discounted_product_code == product_code
  end

  def compute_discount(quantity, unit_price)
    (send(rule, quantity) * unit_price).round(2)
  end

  private

  attr_reader :discounted_product_code, :minimum_amount, :discount, :rule

  def next_item_reduced(quantity)
    quantity / 2 * discount
  end
end
