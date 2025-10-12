class ProductOfferEngine
  OFFERS = [
    ProductOffer.new(discounted_product_code: "R01", minimum_amount: 1, discount: 0.5)
  ]

  def initialize
    # no-op
  end

  def compute_discount(basket_item)
    OFFERS
      .select { |offer| offer.applies_to?(basket_item.code) }
      .map { |offer| offer.compute_discount(basket_item) }
      .reduce(:+) || 0.0
  end

  private
end
