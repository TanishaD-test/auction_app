# app/services/bid_placement_service.rb
class BidPlacementService

  def initialize(auction_id:, buyer_id:, bid_amount:)
    @auction_id = auction_id
    @buyer_id = buyer_id
    @bid_amount = bid_amount
  end

  def call
    Auction.transaction do
      # Lock this auction row for update to prevent concurrent changes
      auction = Auction.lock.find(@auction_id)

      raise "Auction has ended" unless auction.active?

      current_highest_amount = auction.bids.maximum(:amount) || auction.starting_price || 0

      if @bid_amount <= current_highest_amount
        raise "Bid amount must be greater than current highest bid of #{current_highest_amount}"
      end

      # Create the bid
      bid = auction.bids.create!(buyer_id: @buyer_id, amount: @bid_amount)

      # Trigger auto bidding after placing this bid
      # AutoBidService.new(auction, bid).call

      bid
    end
  rescue => e
    # Handle or propagate exceptions as needed
    raise e
  end
end
