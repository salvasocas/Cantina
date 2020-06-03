class Invoice < ApplicationRecord
  belongs_to :profile
  has_many :details
  # accepts_nested_attributes_for :details
  validates :total, :date, presence: true
end
