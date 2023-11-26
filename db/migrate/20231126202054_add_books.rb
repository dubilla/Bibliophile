class AddBooks < ActiveRecord::Migration[7.1]
  def change
    create_table :books do |t|
      t.string :title
      t.string :author
      t.integer :number_of_pages
      t.string :external_id

      t.timestamps
    end
  end
end
