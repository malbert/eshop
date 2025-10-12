# == Schema Information
#
# Table name: carts
#
#  id         :bigint           not null, primary key
#  cart_uuid  :uuid             not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Basket

  attr_reader :items
  def initialize(product_catalog: ProductCatalog.new, delivery_rules: DeliveryFeesEngine.new, product_offers: ProductOfferEngine.new)
    @items = []
    @product_catalog = product_catalog
    @delivery_rules = delivery_rules
    @product_offers = product_offers
  end

  def add(product_code:, quantity: 1)
    product = product_catalog.product(product_code)
    return if product.nil?

    item = items.find { |item| item.code?(product_code) }
    if item.present?
      item.quantity += quantity
    else
      item = BasketItem.new(product:, quantity:)
      items << item
    end

    item
  end

  def total
    basket_price = items.sum(&:total)
    discount = items.map { |item| product_offers.compute_discount(item) }.compact.reduce(:+) || 0.0
    delivery_fees = delivery_rules.compute(basket_price - discount)
    (basket_price - discount + delivery_fees).round(2)
  end

  private

  attr_reader :product_catalog, :delivery_rules, :product_offers
end
