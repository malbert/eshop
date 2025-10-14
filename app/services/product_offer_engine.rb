class ProductOfferEngine
  OFFERS = [
    ProductOffer.new(product_code: "R01", engine: ProductOffers::NextItemHalfPrice),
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

end
