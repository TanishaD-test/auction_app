class BidsController < ApplicationController
  before_action :authenticate_user!

  def create
    service = BidPlacementService.new(
    auction_id: params[:auction_id],
    buyer_id: current_user.id,
    bid_amount: bid_params[:amount].to_f
    )

    bid = service.call
    render json: bid, status: :created
  rescue => e
    render json: { error: e.message }, status: :unprocessable_entity
  end

  private

  def bid_params
    params.require(:bid).permit(:amount)
  end
end
