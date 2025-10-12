# frozen_string_literal: true

require "rails_helper"

RSpec.shared_examples "creates or updates the cart item" do |expected_size, expected_quantity|
  it "creates a new cart_item with right quantity" do
    cart = subject
    aggregate_failures do
      expect(cart.cart_items.size).to eq(expected_size)
      cart_item = cart.cart_items.first

      expect(cart_item.quantity).to eq(expected_quantity)
      expect(cart_item.product).to eq(product)
    end
  end
end

RSpec.describe Clients::AddCartItem, type: :model do
  subject { described_class.run!(product:, cart:, quantity:) }
  let(:product) { create(:product) }
  let(:cart) { nil }
  let(:quantity) { 5 }


  context "when cart does not exists" do

    it "initializes a new cart" do
      expect { subject }.to change { Cart.count }.by(1)
    end

    it_behaves_like "creates or updates the cart item", 1, 5
  end

  context "when no quantity is given" do
    let(:quantity) { nil }

    it "defaults the quantity to 1" do
      cart = subject
      aggregate_failures do
        cart_item = cart.cart_items.first

        expect(cart_item.quantity).to eq(1)
        expect(cart_item.product).to eq(product)
      end
    end
  end

  context "when cart exists" do
    let(:cart) { create(:cart) }

    before do
      cart
    end
    it "does not create a new cart" do
      expect { subject }.not_to change { Cart.count }
    end

    it_behaves_like "creates or updates the cart item", 1, 5
  end

  context "when product does not exists" do
    let(:product) { nil }

    it "fails with an error"  do
      expect { subject }.to raise_error(ActiveInteraction::InvalidInteractionError)
    end
  end


end
