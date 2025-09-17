class AutoBidSettingsController < ApplicationController
  before_action :authenticate_user!

  def create
    auction = Auction.find(params[:auction_id])
    auto_bid_setting = auction.auto_bid_settings.find_or_initialize_by(buyer: current_user)
    auto_bid_setting.max_bid_amount = params[:max_bid_amount]

    if auto_bid_setting.save
      render json: auto_bid_setting, status: :created
    else
      render json: { errors: auto_bid_setting.errors.full_messages }, status: :unprocessable_entity
    end
  end
end
