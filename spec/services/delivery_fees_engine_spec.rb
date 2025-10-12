# frozen_string_literal: true

require "rails_helper"

RSpec.describe DeliveryFeesEngine, type: :model do
  describe ".compute" do
    context "when basket price is below 50" do
      it "returns 4.95 for values strictly less than 50" do
        expect(described_class.compute(0)).to eq(4.95)
        expect(described_class.compute(10.0)).to eq(4.95)
        expect(described_class.compute(49.99)).to eq(4.95)
      end
    end

    context "when basket price is between 50 and 90 (exclusive of 90)" do
      it "returns 2.95 for values >= 50 and < 90" do
        expect(described_class.compute(50.0)).to eq(2.95)
        expect(described_class.compute(75.5)).to eq(2.95)
        expect(described_class.compute(89.99)).to eq(2.95)
      end
    end

    context "when basket price is 90 or more" do
      it "returns 0.0 for values >= 90" do
        expect(described_class.compute(90.0)).to eq(0.0)
        expect(described_class.compute(150.25)).to eq(0.0)
      end
    end

    it "handles boundary transitions correctly" do
      # Explicit boundary checks for clarity
      expect(described_class.compute(49.9999)).to eq(4.95)
      expect(described_class.compute(50.0)).to eq(2.95)
      expect(described_class.compute(89.9999)).to eq(2.95)
      expect(described_class.compute(90.0)).to eq(0.0)
    end
  end
end
