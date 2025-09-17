class CreateAuctions < ActiveRecord::Migration[7.2]
  def change
    create_table :auctions do |t|
      t.string :name, null: false
      t.text :description
      t.decimal :starting_price, default: 0, precision: 10, scale: 2
      t.decimal :msp, null: false, precision: 10, scale: 2
      t.datetime :ends_at, null: false
      t.references :seller, null: false, foreign_key: { to_table: :users }
      t.boolean :completed, default: false, null: false

      t.timestamps
    end
  end
end
