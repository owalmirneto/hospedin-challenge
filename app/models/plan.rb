class Plan < ApplicationRecord
  validates :name, presence: true
  validates :rooms, presence: true, unless: :extra?
  validates :price_cents, presence: true
  validates :trial_period_days, presence: true
end
