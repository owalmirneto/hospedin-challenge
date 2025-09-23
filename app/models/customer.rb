class Customer < ApplicationRecord
  has_many :invoices
  has_many :payments, through: :invoices

  validates :name, presence: true
  validates :email_address, presence: true, uniqueness: true

  def main_gateway
    # Here can use some logic find in users setting what is the main gateway from this customer
    [ :assas, :pagarme ].sample
  end
end
