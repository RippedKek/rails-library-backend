class AddFieldsToBooks < ActiveRecord::Migration[8.0]
  def change
    add_column :books, :available, :boolean, default: true
    add_column :books, :copies_count, :integer, default: 1
    add_column :books, :isbn, :string
  end
end
