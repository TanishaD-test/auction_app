# spec/services/auto_bid_service_spec.rb
require 'rails_helper'

RSpec.describe AutoBidService do
  let(:seller) { create(:user, :seller) }
  let(:auction) { create(:auction, seller: seller, ends_at: 1.hour.from_now, msp: 100) }
  let(:buyer1) { create(:user) }
  let(:buyer2) { create(:user) }

  before do
    create(:auto_bid_setting, auction: auction, buyer: buyer1, max_bid_amount: 150)
    create(:auto_bid_setting, auction: auction, buyer: buyer2, max_bid_amount: 160)
  end

  it 'places auto bids incrementally' do
    first_bid = auction.bids.create!(buyer: buyer1, amount: 10)

    service = described_class.new(auction, first_bid)
    service.call

    auction.reload
    expect(auction.bids.maximum(:amount)).to be > 10
  end
end
