class Customer < ApplicationRecord
  validates :name, presence: true
  validates :email_address, presence: true, uniqueness: true
end
