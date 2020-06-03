class CreateProducts < ActiveRecord::Migration[6.0]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.string :description, null: false
      t.integer :stock, null: false
      t.float :price, null: false
      t.references :category, foreign_key: true

      t.timestamps
    end
  end
end
