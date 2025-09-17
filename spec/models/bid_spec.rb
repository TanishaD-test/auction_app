RSpec.describe Bid, type: :model do
  let(:seller) { create(:user, :seller) }
  let(:buyer) { create(:user) }
  let(:auction) { create(:auction, seller: seller, starting_price: 0, msp: 100, ends_at: 1.hour.from_now) }

  it 'validates presence and numericality of amount' do
    bid = Bid.new(auction: auction, buyer: buyer, amount: nil)
    expect(bid).not_to be_valid
    expect(bid.errors[:amount]).to include("can't be blank")
  end

  it 'validates amount is greater than current highest bid' do
    create(:bid, auction: auction, buyer: buyer, amount: 50)

    low_bid = Bid.new(auction: auction, buyer: buyer, amount: 40)
    expect(low_bid).not_to be_valid
    expect(low_bid.errors[:amount]).to include("must be higher than current highest bid")
  end
end
