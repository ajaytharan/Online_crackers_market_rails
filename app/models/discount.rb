class Discount < ApplicationRecord
  def self.current_discount
    Discount.first_or_create(value: 40)  # Default value 40
  end
end
