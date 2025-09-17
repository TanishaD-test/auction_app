# spec/controllers/auctions_controller_spec.rb
require 'rails_helper'

RSpec.describe AuctionsController, type: :controller do
  let(:seller) { create(:user, :seller) }
  before { sign_in seller }

  describe 'POST #create' do
    it 'creates a valid auction' do
      expect {
        post :create, params: { auction: { name: 'New Auction', description: 'Desc', msp: 100 }, duration: 60 }
      }.to change(Auction, :count).by(1)

      expect(response).to have_http_status(:created)
    end

    it 'returns errors for invalid auction' do
      post :create, params: { auction: { name: '' }, duration: 20 }
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end
