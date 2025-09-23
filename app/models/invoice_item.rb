class InvoiceItem < ApplicationRecord
  belongs_to :invoice
  belongs_to :itemable, polymorphic: true
end
