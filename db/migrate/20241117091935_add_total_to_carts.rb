class AddTotalToCarts < ActiveRecord::Migration[7.2]
  def change
    add_column :carts, :customer_pin_code, :string
    add_column :carts, :over_all_price, :decimal
    add_column :carts, :discount, :integer
    add_column :carts, :final_price, :decimal
  end
end
