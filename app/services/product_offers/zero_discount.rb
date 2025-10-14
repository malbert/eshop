module ProductOffers
  ## This object returns a zero discount
  class ZeroDiscount
    def self.compute_discount(_quantity, _unit_price)
      0.0
    end
  end
end
