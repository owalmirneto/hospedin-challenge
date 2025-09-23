class Product < ApplicationRecord
  has_many :plan_products, dependent: :restrict_with_error
  has_many :plans, through: :plan_books

  enum :kind,  { pms: 0, motor: 1, channel: 2 }

  validates :name, presence: true
  validates :kind, inclusion: { in: Product.kinds.keys }
end
