class CreateDeliveredOrders < ActiveRecord::Migration[7.2]
  def change
    create_table :delivered_orders do |t|
      t.string :customer_name
      t.text :address
      t.string :state
      t.string :pin_code
      t.string :phone
      t.decimal :over_all_price
      t.integer :discount
      t.decimal :final_price

      t.timestamps
    end
  end
end
