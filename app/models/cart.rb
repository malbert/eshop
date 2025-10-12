# == Schema Information
#
# Table name: carts
#
#  id         :bigint           not null, primary key
#  cart_uuid  :uuid             not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Cart < ApplicationRecord
  belongs_to :user, optional: true
  has_many :cart_items, dependent: :destroy
  has_many :products, through: :cart_items

  validates :cart_uuid, presence: true

  before_validation :ensure_cart_uuid

  private

  def ensure_cart_uuid
    self.cart_uuid ||= SecureRandom.uuid
  end
end
