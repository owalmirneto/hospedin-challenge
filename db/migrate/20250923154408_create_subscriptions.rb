class CreateSubscriptions < ActiveRecord::Migration[8.0]
  def change
    create_table :subscriptions do |t|
      t.belongs_to :customer, null: false, foreign_key: true
      t.belongs_to :payment, null: false, foreign_key: true
      t.datetime :trial_start_at, null: false
      t.datetime :start_at, null: false
      t.datetime :expires_at, null: false

      t.timestamps

      t.index [ :customer_id, :payment_id ], unique: true
    end
  end
end
