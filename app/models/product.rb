class Product < ApplicationRecord
  enum :kind,  { pms: 0, motor: 1, channel: 2 }

  validates :name, presence: true
  validates :kind, inclusion: { in: Product.kinds.keys }
end
