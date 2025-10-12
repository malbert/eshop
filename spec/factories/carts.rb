# == Schema Information
#
# Table name: carts
#
#  id         :bigint           not null, primary key
#  cart_uuid  :uuid             not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
FactoryBot.define do
  factory :cart do
    cart_uuid { SecureRandom.uuid }
  end
end
