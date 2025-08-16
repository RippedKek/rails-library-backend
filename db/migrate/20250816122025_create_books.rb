class CreateBooks < ActiveRecord::Migration[8.0]
  def change
    create_table :books do |t|
      t.string :title, null: false
      t.string :author, null: false
      t.date :published_date, null: false
      t.boolean :available, null: false, default: true
      t.integer : copies_count, null: false, default: 0
      t.string :isbn, null: false, unique: true

      t.timestamps
    end

    add_index :books, :title
    add_index :books, :isbn, unique: true, where: "isbn IS NOT NULL"
  end
end
