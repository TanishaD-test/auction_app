# app/services/auto_bid_service.rb
class AutoBidService
  INCREMENT = 10.0

  def initialize(auction, last_bid)
    @auction = auction
    @last_bid = last_bid
  end

  def call
    return unless @auction.active?

    auto_bidders = @auction.auto_bid_settings.where.not(buyer_id: @last_bid.buyer_id)
    return if auto_bidders.empty?

    highest_amount = @auction.highest_bid.amount

    bids_candidates = auto_bidders.map do |auto_bid|
      current_bid = @auction.bids.where(buyer_id: auto_bid.buyer_id).order(amount: :desc).first&.amount || 0
      next_bid_amount = [ highest_amount + INCREMENT, current_bid + INCREMENT ].max
      if next_bid_amount <= auto_bid.max_bid_amount && next_bid_amount > highest_amount
        { buyer_id: auto_bid.buyer_id, amount: next_bid_amount }
      end
    end.compact

    return if bids_candidates.empty?

    next_bid = bids_candidates.min_by { |b| b[:amount] }

    # Place bid safely using BidPlacementService (to get proper locking)
    BidPlacementService.new(
      auction_id: @auction.id,
      buyer_id: next_bid[:buyer_id],
      bid_amount: next_bid[:amount]
    ).call
  rescue => e
    Rails.logger.error("AutoBidService error: #{e.message}")
  end
end
