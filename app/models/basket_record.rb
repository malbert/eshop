# == Schema Information
#
# Table name: baskets
#
#  id           :bigint           not null, primary key
#  delivery_fee :float
#  discount     :float
#  total_price  :float
#  uuid         :uuid             not null
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
class BasketRecord < ApplicationRecord
  self.table_name = "baskets"

  has_many :basket_items, dependent: :destroy, foreign_key: :basket_id


  def items_price
    basket_items.eager_load(:product).sum { |item| item.quantity * item.unit_price }
  end
end
