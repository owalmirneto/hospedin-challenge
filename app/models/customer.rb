class Customer < ApplicationRecord
  has_many :invoices
  has_many :payments, through: :invoices

  validates :name, presence: true
  validates :email_address, presence: true, uniqueness: true
end
