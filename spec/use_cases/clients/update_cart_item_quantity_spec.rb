# frozen_string_literal: true

require "rails_helper"

RSpec.describe Clients::UpdateCartItemQuantity, type: :model do
  subject { described_class.run!(cart_item:, quantity:) }

  let(:product) { create(:product) }
  let(:cart) { create(:cart) }
  let(:quantity) { 2 }
  let(:initial_quantity) { 5 }
  let(:cart_item) { cart.cart_items.create!(product:, quantity: initial_quantity) }

  context "when decreasing quantity and item remains in cart" do
    it "updates the cart_item quantity and returns the cart" do
      result = subject
      aggregate_failures do
        expect(result).to eq(cart)
        expect(cart_item.reload.quantity).to eq(3)
      end
    end
  end

  context "when removing exactly the remaining quantity" do
    let(:initial_quantity) { 2 }

    it "destroys the cart_item and returns the cart" do
      subject
      cart.reload
      expect(cart.cart_items).to be_empty
      expect(subject).to eq(cart)
    end
  end

  context "when trying to remove more than available" do
    let(:initial_quantity) { 1 }

    it "fails with an error" do
      expect { subject }.to raise_error(ActiveInteraction::InvalidInteractionError)
    end
  end
end
