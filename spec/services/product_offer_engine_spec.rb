# frozen_string_literal: true

require "rails_helper"

RSpec.describe ProductOfferEngine do
  describe ".compute" do
    subject { described_class.new }
    let(:red_widget) { ProductCatalog::RED_WIDGET }
    let(:blue_widget) { ProductCatalog::BLUE_WIDGET }
    let(:green_widget) { ProductCatalog::GREEN_WIDGET }

    context "when widget has no offer" do
      let(:basket) { Basket.new }

      before do
        basket.add(product_code: blue_widget.code, quantity: 10)
      end

      it "computes 0.0 as discount" do
        aggregate_failures do
          basket.items.map do |item|
            discount = subject.compute_discount(item)
            expect(discount).to be_zero
          end
        end
      end
    end

    context "when widget has an offer" do
      let(:basket) { Basket.new }

      before do
        basket.add(product_code: red_widget.code, quantity: 10)
      end

      it "computes the discount" do
        aggregate_failures do
          basket.items.map do |item|
            discount = subject.compute_discount(item)
            total = item.price * item.quantity
            expect(discount).to eq(total * 0.75)
          end
        end
      end
    end

    context "when widget has an offer among others" do
      let(:basket) { Basket.new }

      before do
        basket.add(product_code: red_widget.code, quantity: 10)
        basket.add(product_code: green_widget.code, quantity: 8)
        basket.add(product_code: blue_widget.code, quantity: 6)
      end

      it "computes the discount" do
        aggregate_failures do
          basket.items.map do |item|
            discount = subject.compute_discount(item)
            total = item.price * item.quantity
            expect(discount).to eq(total * 0.75)
          end
        end
      end
    end
  end
end
