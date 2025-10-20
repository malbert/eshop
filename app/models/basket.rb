class Basket

  def initialize(
      product_catalog: ProductCatalog.new,
      delivery_rules: DeliveryFeesEngine.new,
      product_offers: ProductOfferEngine.new
  )
    @product_catalog = product_catalog
    @delivery_rules = delivery_rules
    @product_offers = product_offers
    @basket_record = BasketRecord.create(uuid: SecureRandom.uuid)
  end

  def add(product_code:, quantity: 1)
    product = product_catalog.product(product_code)
    return if product.nil?

    item = basket_items.find { |item| item.code?(product_code) }
    if item.present?
      item.update(quantity: (item.quantity + quantity))
      return item
    end

    basket_items.create(product:, quantity:)
  end

  def total
    basket_price = basket_record.items_price
    discount = compute_discount
    total_without_delivery = basket_price - discount
    delivery_fee = delivery_fees(total_without_delivery)
    total_price = (total_without_delivery + delivery_fees(total_without_delivery)).round(2)
    basket_record.update(discount:, delivery_fee:, total_price:)
    total_price
  end

  private

  attr_reader :basket_record, :product_catalog, :delivery_rules, :product_offers

  delegate :basket_items, to: :basket_record

  def compute_discount
    basket_items.map { |item| product_offers.compute_discount(item) }.compact.reduce(:+) || 0.0
  end

  def delivery_fees(amount)
    delivery_rules.compute(amount)
  end
end
