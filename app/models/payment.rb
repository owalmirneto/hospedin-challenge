class Payment < ApplicationRecord
  belongs_to :invoice

  enum :status, { pending: 0, paid: 1, overdue: 2, refunded: 3, canceled: 4, expired: 5 }
  enum :gateway, { asaas: 0 }
end
