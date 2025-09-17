class Bid < ApplicationRecord
  belongs_to :auction
  belongs_to :buyer, class_name: "User"

  validates :amount, presence: true, numericality: { greater_than: 0 }
  validate :amount_higher_than_current_bid

  after_commit :trigger_auto_bidding

  private

  def amount_higher_than_current_bid
    return if amount.nil? || auction.nil? # skip validation if amount or auction is missing

    highest_amount = auction.highest_bid&.amount.to_f || auction.starting_price.to_f
    if amount <= highest_amount
      errors.add(:amount, "must be higher than current highest bid")
    end
  end

  def trigger_auto_bidding
    AutoBidService.new(auction, self).call
  end
end
