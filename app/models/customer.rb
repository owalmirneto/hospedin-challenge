class Customer < ApplicationRecord
  has_many :invoices

  validates :name, presence: true
  validates :email_address, presence: true, uniqueness: true
end
