class Product < ApplicationRecord
  belongs_to :category
  # has_many :details
  has_one_attached :image
  
  validates :name, :price, :description, :category_id, :stock, presence: true
  validates :price, numericality: true
end
