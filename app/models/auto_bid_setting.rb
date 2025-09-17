class AutoBidSetting < ApplicationRecord
  belongs_to :auction
  belongs_to :buyer, class_name: "User"

  validates :max_bid_amount, presence: true, numericality: { greater_than: 0 }
end
