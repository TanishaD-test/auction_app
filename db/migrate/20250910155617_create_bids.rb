class CreateBids < ActiveRecord::Migration[7.2]
  def change
    create_table :bids do |t|
      t.decimal :amount, null: false, precision: 10, scale: 2
      t.references :auction, null: false, foreign_key: true
      t.references :buyer, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
