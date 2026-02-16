class AddDetailsToComments < ActiveRecord::Migration[8.1]
  def change
    add_reference :comments, :blog, null: false, foreign_key: true
    add_column :comments, :body, :text
  end
end
