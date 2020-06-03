class Product < ApplicationRecord
  belongs_to :category
  has_many :details
  
  validates :name, :price, :description, :category_id, :stock, presence: true
  validates :price, numericality: true
end
