class Cart < ApplicationRecord
  belongs_to :user
  after_initialize :set_default_product_details

  enum status: { active: 0, ordered: 1, delivered: 2 }

  validates :customer_name, :customer_address, :customer_pin_code, :customer_phone, presence: true, if: :status_ordered?

  private

  def set_default_product_details
    self.product_details ||= []
  end

  def status_ordered?
    status == 1
  end
end
