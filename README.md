# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Overview
# This is a Ruby on Rails backend application implementing a simple auction system with the following features:

- Sellers list items for auction with a minimum selling price (MSP) and auction duration.
- Buyers place manual bids or set up automatic bidding with a maximum bid amount.
- Auctions close after the duration ends, determining the winner as the highest bidder meeting the MSP.
- Winner notification is handled (via mailer).
- The app exposes RESTful JSON APIs but currently has no frontend views.

* Ruby version - 3.1.2

* System dependencies
    - make sure to setup mysql
    - Using ActiveJob , you can use sidekiq and redis
    - Using Devise gem for authentication
    - Bundler installed

* Database creation 
    - bin/rails db:create db:migrate
    - No frontend exists; interact via console

* How to run the test suite
    - bundle exec rspec

* Services (job queues, cache servers, search engines, etc.)
    - AutoBidService triggers on bid creation to handle automatic bidding.
    - AuctionCompletionJob handles auction closing and notifications.

* Assumptions
    - Auction bidding increments fixed at 10.0
    - Single item per auction


How to Test the Application (via Rails Console)
1. Create Users
# Create a seller
seller = User.create!(name: 'Seller1', email: 'seller3@example.com', password: 'password123', role: :seller)

# Create buyers
buyer1 = User.create!(name: 'buyer1', email: 'buyer1@example.com', password: 'password123', role: :buyer)
buyer2 = User.create!(name: 'buyer2', email: 'buyer2@example.com', password: 'password123', role: :buyer)

2. Seller creates an Auction
auction = seller.auctions.create!(
  name: 'Vintage Vase',
  description: 'A beautiful antique vase.',
  msp: 100.00,
  starting_price: 0.0,
  ends_at: 5.minutes.from_now
)

3. Buyers place Manual Bids
# Buyer1 places a bid of RS.50 (below MSP)
bid1 = auction.bids.create!(buyer: buyer1, amount: 50)

# Buyer2 places a bid of RS.120 (above MSP)
bid2 = auction.bids.create!(buyer: buyer2, amount: 120)

4. Buyer sets up Automatic Bidding
# Buyer1 sets auto-bid max amount $150
auction.auto_bid_settings.create!(buyer: buyer1, max_bid_amount: 150)

5. Automatic bidding triggers when outbid
# When Buyer2 places a manual bid, Buyer1 will automatically outbid if possible — check bids like below:
   => auction.bids.order(amount: :desc).pluck(:buyer_id, :amount)
You'll see the auto bids being placed automatically.

6. Auction Completion Job
# Auctions complete automatically after ends_at time via AuctionCompletionJob. To test manually(in console),
AuctionCompletionJob.perform_now(auction.id)

# This will:
- Mark auction as completed.
- Determine winner if MSP met.
- Send notification emails (you can see it on console).

