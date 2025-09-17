class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum role: { buyer: 0, seller: 1 }

  has_many :auctions, dependent: :destroy, foreign_key: "seller_id"
  has_many :bids, dependent: :destroy, foreign_key: "buyer_id"
  has_many :auto_bid_settings, foreign_key: "buyer_id", dependent: :destroy

  validates :name, presence: true
end
