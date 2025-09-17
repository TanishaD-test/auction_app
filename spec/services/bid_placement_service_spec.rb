# spec/services/bid_placement_service_spec.rb
require 'rails_helper'

RSpec.describe BidPlacementService do
  let(:auction) { create(:auction) }
  let(:buyer1) { create(:user) }
  let(:buyer2) { create(:user) }

  it 'places a bid successfully' do
    service = described_class.new(auction_id: auction.id, buyer_id: buyer1.id, bid_amount: 20)
    bid = service.call
    expect(bid.amount).to eq(20)
    expect(bid.auction).to eq(auction)
  end

  it 'raises error for bid <= current highest' do
    described_class.new(auction_id: auction.id, buyer_id: buyer1.id, bid_amount: 20).call
    expect {
      described_class.new(auction_id: auction.id, buyer_id: buyer2.id, bid_amount: 19).call
    }.to raise_error(/Bid amount must be greater/)
  end

  context 'simulated concurrency' do
    it 'handles concurrent bids safely' do
      threads = []
      results = []

      threads << Thread.new do
        begin
          bid = described_class.new(auction_id: auction.id, buyer_id: buyer1.id, bid_amount: 30).call
          results << { success: true, bid: bid }
        rescue => e
          results << { success: false, error: e.message }
        end
      end

      threads << Thread.new do
        begin
          bid = described_class.new(auction_id: auction.id, buyer_id: buyer2.id, bid_amount: 35).call
          results << { success: true, bid: bid }
        rescue => e
          results << { success: false, error: e.message }
        end
      end

      threads.each(&:join)

      auction.reload
      highest_amt = auction.bids.maximum(:amount)

      expect(highest_amt).to eq(35)
      expect(results.count { |r| r[:success] }).to be >= 1
    end
  end
end
