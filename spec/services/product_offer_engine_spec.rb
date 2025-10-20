# frozen_string_literal: true

require "rails_helper"

RSpec.describe ProductOfferEngine do
  describe ".compute" do
    subject { described_class.new }
    let(:blue_widget) { create(:product, :blue_widget) }
    let(:red_widget) { create(:product, :red_widget) }
    let(:green_widget) { create(:product, :green_widget) }

    context "when widget has no offer" do
      let(:basket) { Basket.new }

      before do
        basket.add(product_code: blue_widget.code, quantity: 10)
      end

      it "computes 0.0 as discount" do
        aggregate_failures do
          basket.basket_items.map do |item|
            discount = subject.compute_discount(item)
            expect(discount).to be_zero
          end
        end
      end
    end

    context "when widget has an offer" do
      let(:basket) { Basket.new }
      let(:red_widget_expectation) { red_widget.unit_price.round(2) }

      before do
        basket.add(product_code: red_widget.code, quantity: 5)
      end

      it "computes the discount" do
        aggregate_failures do
          basket.basket_items.map do |item|
            discount = subject.compute_discount(item)
            expect(discount).to be_within(0.01).of(red_widget_expectation)
          end
        end
      end
    end

    context "when widget has an offer among others" do
      let(:basket) { Basket.new }
      let(:red_widget_expectation) { 2.5 * red_widget.unit_price.round(2) }
      let(:green_widget_expectation) { 0 }
      let(:blue_widget_expectation) { 0 }

      before do
        basket.add(product_code: red_widget.code, quantity: 10)
        basket.add(product_code: green_widget.code, quantity: 8)
        basket.add(product_code: blue_widget.code, quantity: 6)
      end

      it "computes the discount" do
        aggregate_failures do
          basket.basket_items.map do |item|
            discount = subject.compute_discount(item)
            case item.code
            when red_widget.code
              expect(discount).to be_within(0.01).of(red_widget_expectation)
            when green_widget.code
              expect(discount).to be_within(0.01).of(green_widget_expectation)
            when blue_widget.code
              expect(discount).to be_within(0.01).of(blue_widget_expectation)
            end
          end
        end
      end
    end
  end
end
