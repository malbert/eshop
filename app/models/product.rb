# == Schema Information
#
# Table name: products
#
#  id         :bigint           not null, primary key
#  code       :string           not null
#  currency   :string           default("USD"), not null
#  name       :string           not null
#  unit_price :float            not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Product < ApplicationRecord

  has_many :basket_items

end
