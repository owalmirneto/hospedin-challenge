class CreatePlanProducts < ActiveRecord::Migration[8.0]
  def change
    create_table :plan_products do |t|
      t.belongs_to :plan, null: false, foreign_key: true
      t.belongs_to :product, null: false, foreign_key: true

      t.timestamps

      t.index [ :plan_id, :product_id ], unique: true
    end
  end
end
