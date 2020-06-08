class Profile < ApplicationRecord
  has_many :invoices
  belongs_to :user
  validates :first_name, :last_name, :balance, presence: true
  validates :ci, presence: true, uniqueness: true
end
