# spec/models/auction_spec.rb
require 'rails_helper'

RSpec.describe Auction, type: :model do
  let(:auction) { build(:auction) }

  it { is_expected.to validate_presence_of(:name) }      # You used 'name' in validation? Should be 'name'.
  it { is_expected.to validate_presence_of(:msp) }
  it { is_expected.to validate_presence_of(:ends_at) }

  describe '#active?' do
    it 'returns true if ends_at is in the future' do
      auction.ends_at = 1.hour.from_now
      expect(auction.active?).to be true
    end

    it 'returns false if ended' do
      auction.ends_at = 1.hour.ago
      expect(auction.active?).to be false
    end
  end

  describe '#sold?' do
    it 'returns true if highest bid >= msp' do
      auction.save!
      create(:bid, auction: auction, amount: auction.msp + 10)
      expect(auction.sold?).to be true
    end

    it 'returns false if no bids or bids below msp' do
      auction.save!
      expect(auction.sold?).to be false
      create(:bid, auction: auction, amount: auction.msp - 10)
      expect(auction.sold?).to be false
    end
  end
end
