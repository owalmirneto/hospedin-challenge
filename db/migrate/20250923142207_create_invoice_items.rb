class CreateInvoiceItems < ActiveRecord::Migration[8.0]
  def change
    create_table :invoice_items do |t|
      t.belongs_to :invoice, null: false, foreign_key: true
      t.belongs_to :itemable, null: false, polymorphic: true
      t.integer :price_cents, default: 0

      t.timestamps
    end
  end
end
