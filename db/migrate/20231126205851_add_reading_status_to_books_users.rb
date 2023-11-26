class AddReadingStatusToBooksUsers < ActiveRecord::Migration[7.1]
  def change
    add_column :books_users, :reading_status, :integer, default: 0
  end
end
