class CreateLoans < ActiveRecord::Migration[7.1]
  def change
    create_table :loans do |t|
      t.references :book,   null: false, foreign_key: { on_delete: :cascade }
      t.references :member, null: false, foreign_key: { on_delete: :cascade }
      t.date     :due_date,    null: false
      t.datetime :returned_at
      t.integer  :status,      null: false, default: 0  # enum: 0=borrowed,1=returned,2=overdue

      t.timestamps
    end

    add_index :loans, [:book_id, :member_id, :status]

    add_check_constraint :loans, "due_date >= CURRENT_DATE", name: "loans_due_date_not_past"
  end
end
