class CreateDiscounts < ActiveRecord::Migration[7.2]
  def change
    create_table :discounts do |t|
      t.integer :value

      t.timestamps
    end
  end
end
