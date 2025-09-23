class Plan < ApplicationRecord
  DEFAULT_PERIOD_DAYS = 30

  has_many :plan_products, dependent: :restrict_with_error
  has_many :products, through: :plan_books

  validates :name, presence: true
  validates :rooms, presence: true, unless: :extra?
  validates :price_cents, presence: true
  validates :trial_period_days, presence: true
end
