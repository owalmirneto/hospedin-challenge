class CreatePlans < ActiveRecord::Migration[8.0]
  def change
    create_table :plans do |t|
      t.string :name, null: false
      t.integer :rooms
      t.integer :price_cents, null: false
      t.integer :trial_period_days, null: false, default: 7
      t.boolean :extra, null: false, default: false

      t.timestamps
    end
  end
end
