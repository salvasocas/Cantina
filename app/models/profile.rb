class Profile < ApplicationRecord
  has_many :invoices
  validates :first_name, :last_name, :balance, presence: true
  validates :email, presence: true, uniqueness: true,
end
