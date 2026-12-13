class AddDetailsToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :name, :string
    add_column :users, :department, :string
    add_column :users, :student_number, :string
  end
end
