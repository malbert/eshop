class Product

  def initialize(code:, currency:, name:, price:)
    @code = code
    @currency = currency
    @name = name
    @price = price
  end

  private

  attr_reader :code, :currency, :name, :price
end
