class CreateAutoBidSettings < ActiveRecord::Migration[7.2]
  def change
    create_table :auto_bid_settings do |t|
      t.decimal :max_bid_amount, null: false, precision: 10, scale: 2
      t.references :auction, null: false, foreign_key: true
      t.references :buyer, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
