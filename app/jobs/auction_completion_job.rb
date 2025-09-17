class AuctionCompletionJob < ApplicationJob
  queue_as :default

  def perform(auction_id)
    auction = Auction.find(auction_id)

    return if auction.completed?

    if Time.current >= auction.ends_at
      auction.update(completed: true)

      if auction.sold?
        AuctionMailer.auction_winner_notification(auction, auction.winner?).deliver_later
      end
    else
      AuctionCompletionJob.set(wait_until: auction.ends_at).perform_later(auction.id)
    end
  end
end
