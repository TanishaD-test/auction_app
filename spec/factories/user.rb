# spec/factories/users.rb
FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "user#{n}@example.com" }
    name { "Test User" }
    password { 'password123' }
    password_confirmation { 'password123' }
    role { :buyer }
  end
end

# spec/factories/auctions.rb
FactoryBot.define do
  factory :auction do
    name { "Test Auction" }
    description { "Auction description" }
    msp { 100 }
    ends_at { 1.hour.from_now }
    starting_price { 0 }
    completed { false }
    association :seller, factory: [ :user, :seller ]
  end
end

# spec/factories/bids.rb
FactoryBot.define do
  factory :bid do
    association :buyer, factory: :user
    association :auction
    amount { 10 }
  end
end

# spec/factories/auto_bid_settings.rb
FactoryBot.define do
  factory :auto_bid_setting do
    association :buyer, factory: :user
    association :auction
    max_bid_amount { 200 }
  end
end
