class AddUserToBooks < ActiveRecord::Migration[7.0]
  def change
    # Add user reference to books, allowing null values temporarily
    add_reference :books, :user, foreign_key: true, null: true
  end
end
