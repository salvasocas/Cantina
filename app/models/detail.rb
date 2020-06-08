class Detail < ApplicationRecord
  # belongs_to :product
  belongs_to :invoice
  validates :product_price_per_unit, :product_quantity, :product_total, presence:true
end
