# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


unless Product.count.zero?
  Product.create!(code: "R01", currency: "USD", name: "Red Widget", unit_price: 32.95)
  Product.create!(code: "G01", currency: "USD", name: "Green Widget", unit_price: 24.95)
  Product.create!(code: "B01", currency: "USD", name: "Blue Widget", unit_price: 7.95)
end
