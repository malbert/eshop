# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Clients::UpdateCartItemQuantity, type: :model do
  let(:cart) { instance_double(Cart) }
  let(:cart_item) { instance_double('CartItem') }

  before do
    allow(cart_item).to receive(:cart).and_return(cart)
  end

  describe '#execute' do
    it 'decreases the quantity and updates the cart item when new quantity > 0' do
      allow(cart_item).to receive(:quantity).and_return(5)

      expect(cart_item)
        .to receive(:update!)
        .with(quantity: 3)
        .and_return(true)

      result = described_class.run!(cart_item: cart_item, quantity: 2)

      expect(result).to eq(cart)
    end

    it 'destroys the cart item when new quantity reaches zero' do
      allow(cart_item).to receive(:quantity).and_return(2)

      expect(cart_item)
        .to receive(:destroy!)
        .and_return(true)

      result = described_class.run!(cart_item: cart_item, quantity: 2)

      expect(result).to eq(cart)
    end
  end

  describe 'validations' do
    it 'adds an error when quantity to remove is higher than current quantity' do
      allow(cart_item).to receive(:quantity).and_return(1)

      outcome = described_class.run(cart_item: cart_item, quantity: 2)

      expect(outcome).not_to be_valid
      expect(outcome.errors.details[:quantity].first[:error]).to eq(:too_high)
    end
  end
end
