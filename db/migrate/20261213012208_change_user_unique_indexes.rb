class ChangeUserUniqueIndexes < ActiveRecord::Migration[8.1]
  def change
    remove_index :users, :email, unique: true,
                 if_exists: true

    add_index :users, :student_number,
              unique: true, if_not_exists: true
  end
end