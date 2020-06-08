class CreateProfiles < ActiveRecord::Migration[6.0]
  def change
    create_table :profiles do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.boolean :client, default: false
      t.string :ci, null: false
      t.float :balance, null: false

      t.timestamps
    end
  end
end
