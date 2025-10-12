class ProductCatalog

  PRODUCTS = [
    RED_WIDGET = Product.new(code: "R01", currency: "USD", name: "Red Widget", price: 32.95),
    GREEN_WIDGET = Product.new(code: "G01", currency: "USD", name: "Green Widget", price: 24.95),
    BLUE_WIDGET = Product.new(code: "B01", currency: "USD", name: "Blue Widget", price: 7.95),
  ]

  def initialize(products: PRODUCTS)
    @products = products
  end

  def product(product_code)
    products.find { |product| product.code == product_code }
  end

  private

  attr_reader :products


end
