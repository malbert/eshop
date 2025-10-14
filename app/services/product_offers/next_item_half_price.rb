module ProductOffers
  class NextItemHalfPrice
    DISCOUNT = 0.5.freeze
    def self.compute(quantity, unit_price)
      (quantity / 2 * DISCOUNT * unit_price).round(2)
    end
  end
end
