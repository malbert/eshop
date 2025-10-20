class ProductCatalog

  def initialize(scope: Product)
    @scope = Product
  end

  def product(product_code)
    scope.find_by(code: product_code)
  end

  private

  attr_reader :scope
end
