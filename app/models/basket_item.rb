# == Schema Information
#
# Table name: basket_items
#
#  id         :bigint           not null, primary key
#  quantity   :integer          default(0), not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#  basket_id  :bigint           not null
#  product_id :bigint           not null
#
# Indexes
#
#  index_basket_items_on_basket_id   (basket_id)
#  index_basket_items_on_product_id  (product_id)
#
# Foreign Keys
#
#  fk_rails_...  (basket_id => baskets.id)
#  fk_rails_...  (product_id => products.id)
#
class BasketItem < ApplicationRecord

  belongs_to :basket_record, foreign_key: :basket_id
  belongs_to :product

  delegate :unit_price, :code, to: :product

  def code?(product_code)
    product.code == product_code
  end

  def total
    unit_price * quantity
  end
end
