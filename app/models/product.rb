class Product

  attr_reader :code, :currency, :name, :price
  def initialize(code:, currency:, name:, price:)
    @code = code
    @currency = currency
    @name = name
    @price = price
  end
end
