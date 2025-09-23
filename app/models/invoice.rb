class Invoice < ApplicationRecord
  belongs_to :customer

  has_many :payments
  has_many :items, class_name: "InvoiceItem"

  accepts_nested_attributes_for :payments
  accepts_nested_attributes_for :items

  enum :status, { pending: 0, paid: 1, failed: 2, cancelled: 3 }
end
