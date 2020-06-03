class CreateInvoices < ActiveRecord::Migration[6.0]
  def change
    create_table :invoices do |t|
      t.date :date, null: false
      t.numeric :total, null: false
      t.references :user, foreign_key: true

      t.timestamps
    end
  end
end
