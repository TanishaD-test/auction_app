class AuctionsController < ApplicationController
  before_action :authenticate_user!

  def create
    auction = current_user.auctions.build(auction_params)
    auction.ends_at = Time.current + 10.to_i.minutes
    auction.starting_price ||= 0

    if auction.save
      AuctionCompletionJob.set(wait_until: auction.ends_at).perform_later(auction.id)
      render json: auction, status: :created
    else
      render json: { errors: auction.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def auction_params
    params.require(:auction).permit(:name, :description, :msp)
  end
end
