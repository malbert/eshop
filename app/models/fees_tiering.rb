class FeesTiering
  attr_reader :price
  def initialize(budget_range, price)
    @budget_range = budget_range
    @price = price
  end

  def include?(basket_price)
    budget_range.include?(basket_price)
  end

  private

  attr_reader :budget_range
end
