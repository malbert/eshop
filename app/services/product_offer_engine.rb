class ProductOfferEngine

  OFFERS = [
    ProductOffer.new(discounted_product_code:, minimum_amount: 1, discount: 0.5)
  ]

  def initialize
    #no-op
  end

  def compute_discount(basket_item)
    OFFERS
      .select { |offer| offer.applies_to?(basket_item.product_code) }
      .map { |offer| offer.compute_discount(basket_item.quantity) }
  end

  private



end
