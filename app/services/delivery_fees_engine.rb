
class DeliveryFeesEngine

  TIERS = [
    FeesTiering.new(0...50, 4.95),
    FeesTiering.new(50...90, 2.95),
    FeesTiering.new(90.., 0.0),
  ]

  def self.compute(basket_price)
    TIERS
      .find { |tier| tier.include?(basket_price) }
      .price
  end

end
