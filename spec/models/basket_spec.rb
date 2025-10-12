# frozen_string_literal: true

require "rails_helper"

RSpec.describe Basket, type: :model do

  describe "#add" do
    let(:basket) { described_class.new }

    context "when product code exists" do
      it "adds a new BasketItem with the given quantity" do
        item = basket.add(product_code: ProductCatalog::BLUE_WIDGET.code, quantity: 2)
        aggregate_failures do
          expect(item).to be_a(BasketItem)
          expect(item.code?(ProductCatalog::BLUE_WIDGET.code)).to be(true)
          expect(item.quantity).to eq(2)
          expect(basket.items).to include(item)
        end
      end

      it "increments quantity when adding the same product again" do
        basket.add(product_code: ProductCatalog::RED_WIDGET.code, quantity: 1)
        item_again = basket.add(product_code: ProductCatalog::RED_WIDGET.code, quantity: 3)

        aggregate_failures do
          expect(item_again).to be_a(BasketItem)
          expect(item_again.code?(ProductCatalog::RED_WIDGET.code)).to be(true)
          expect(item_again.quantity).to eq(4)
          expect(basket.items.size).to eq(1)
        end
      end
    end

    context "when product code is unknown" do
      it "returns nil and does not add any item" do
        aggregate_failures do
          expect(basket.items).to be_empty
          result = basket.add(product_code: "UNKNOWN", quantity: 1)
          expect(result).to be_nil
          expect(basket.items).to be_empty
        end
      end
    end
  end

  describe "#total" do
    # Use test doubles to isolate Basket's total calculation logic
    let(:basket) { described_class.new }

    let(:red_widget) { ProductCatalog::RED_WIDGET }
    let(:blue_widget) { ProductCatalog::BLUE_WIDGET }
    let(:green_widget) { ProductCatalog::GREEN_WIDGET }


    describe "case 1: B01, G01 " do
      before do
        basket.add(product_code: blue_widget.code , quantity: 1)
        basket.add(product_code: green_widget.code , quantity: 1)
      end

      it "returns $37.85" do
        expect(basket.total).to eq(37.85)
      end
    end

    describe "case 1: R01, R01 " do
      before do
        basket.add(product_code: red_widget.code , quantity: 2)
      end

      it "returns $37.85" do
        expect(basket.total).to eq(54.37)
      end
    end

    describe "case 1: R01, G01 " do
      before do
        basket.add(product_code: red_widget.code , quantity: 1)
        basket.add(product_code: green_widget.code , quantity: 1)
      end

      it "returns $60.85" do
        expect(basket.total).to eq(60.85)
      end
    end

    describe "case 1: B01, B01, R01, R01, R01  " do
      before do
        basket.add(product_code: blue_widget.code , quantity: 2)
        basket.add(product_code: red_widget.code , quantity: 3)
      end

      it "returns $60.85" do
        expect(basket.total).to eq(98.27)
      end
    end
  end
end
