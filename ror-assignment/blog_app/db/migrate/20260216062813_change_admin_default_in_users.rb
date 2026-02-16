class ChangeAdminDefaultInUsers < ActiveRecord::Migration[8.1]
  def change
    change_column_default :users, :admin, from: nil, to: false
  end
end
