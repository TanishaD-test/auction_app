# app/mailers/auction_mailer.rb
class AuctionMailer < ApplicationMailer
  default from: "notifications@example.com"  # set your default sender

  def auction_winner_notification(auction, winner)
    @auction = auction
    @winner = winner

    mail(to: @winner.email, subject: "Congratulations! #{@winner.name} won the auction for #{@auction.name}")
  end
end
