class CreatePayments < ActiveRecord::Migration[8.0]
  def change
    create_table :payments do |t|
      t.belongs_to :invoice, null: false, foreign_key: true
      t.integer :status, null: false, default: 0
      t.integer :gateway, null: false, default: 0
      t.integer :total_amount_cents
      t.string :gateway_payment_id
      t.jsonb :gateway_payload, default: {}

      t.timestamps
    end
  end
end
