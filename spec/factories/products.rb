FactoryBot.define do
  factory :product do
    currency { "USD" }

    trait :red_widget do
      code { "R01" }
      name { "Red Widget" }
      unit_price { 32.95 }
    end

    trait :green_widget do
      code { "G01" }
      name { "Green Widget" }
      unit_price { 24.95 }
    end

    trait :blue_widget do
      code { "B01" }
      name { "Blue Widget" }
      unit_price { 7.95 }
    end
  end
end
