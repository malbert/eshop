class Product
  attr_reader :code, :currency, :name, :unit_price
  def initialize(code:, currency:, name:, unit_price:)
    @code = code
    @currency = currency
    @name = name
    @unit_price = unit_price
  end
end
