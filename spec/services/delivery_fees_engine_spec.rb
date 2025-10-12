# frozen_string_literal: true

require "rails_helper"

RSpec.describe DeliveryFeesEngine do
  subject { described_class.new }
  describe ".compute" do
    context "when basket price is below 50" do
      it "returns 4.95 for values strictly less than 50" do
        aggregate_failures do
          expect(subject.compute(0)).to eq(4.95)
          expect(subject.compute(25)).to eq(4.95)
          expect(subject.compute(49.99)).to eq(4.95)
        end
      end
    end

    context "when basket price is between 50 and 90 (exclusive of 90)" do
      it "returns 2.95 for values >= 50 and < 90" do
        aggregate_failures do
          expect(subject.compute(50.0)).to eq(2.95)
          expect(subject.compute(75.5)).to eq(2.95)
          expect(subject.compute(89.99)).to eq(2.95)
        end
      end
    end

    context "when basket price is 90 or more" do
      it "returns 0.0 for values >= 90" do
        aggregate_failures do
          expect(subject.compute(90.0)).to eq(0.0)
          expect(subject.compute(150.25)).to eq(0.0)
        end
      end
    end

    it "handles boundary transitions correctly" do
      aggregate_failures do
        expect(subject.compute(49.9999)).to eq(4.95)
        expect(subject.compute(50.0)).to eq(2.95)
        expect(subject.compute(89.9999)).to eq(2.95)
        expect(subject.compute(90.0)).to eq(0.0)
      end
    end
  end
end
