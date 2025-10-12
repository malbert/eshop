
FactoryBot.define do
  factory :product do
    code { SecureRandom.uuid }
    name { Faker::Name.name }
    price { Faker::Number.decimal(l_digits: 2) }
    currency { "USD" }

    trait :red_widget do
      code { "R01" }
      name { "Red Widget" }
      price { 32.95 }
    end

    trait :green_widget do
      code { "G01" }
      name { "Green Widget" }
      price { 24.95 }
    end

    trait :blue_widget do
      code { "B01" }
      name { "Blue Widget" }
      price { 7.95 }
    end
  end
end
