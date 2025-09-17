class Auction < ApplicationRecord
  belongs_to :seller, class_name: "User"
  has_many :bids, dependent: :destroy
  has_many :auto_bid_settings, dependent: :destroy

  validates :name, :msp, :ends_at, presence: true

  def active?
    ends_at > Time.current
  end

  def highest_bid
    bids.order(amount: :desc).first
  end

  def sold?
    highest_bid&.amount.to_f > msp.to_f
  end

  def winner?
    sold? ? highest_bid.buyer : nil
  end
end
