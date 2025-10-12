# frozen_string_literal: true

require "rails_helper"

RSpec.describe Clients::AddCartItem, type: :model do
  subject { described_class.run!(product:, cart:, quantity:) }
  let(:product) { create(:product) }
  let(:cart) { nil }
  let(:quantity) { 5 }


end
