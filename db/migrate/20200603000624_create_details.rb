class CreateDetails < ActiveRecord::Migration[6.0]
  def change
    create_table :details do |t|
      t.numeric :product_price_per_unit, null: false
      t.integer :product_quantity, null: false
      t.numeric :product_total, null: false
      # t.references :product, null: false, foreign_key: true
      t.references :invoice, null: false, foreign_key: true

      t.timestamps
    end
  end
end
