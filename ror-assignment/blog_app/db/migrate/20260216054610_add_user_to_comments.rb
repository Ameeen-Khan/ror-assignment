class AddUserToComments < ActiveRecord::Migration[8.1]
  def up
    # 1. Add column as nullable first
    add_reference :comments, :user, null: true, foreign_key: true

    # 2. Assign existing comments to the first user
    first_user = User.first
    if first_user
      Comment.where(user_id: nil).update_all(user_id: first_user.id)
    end

    # 3. Now enforce NOT NULL
    change_column_null :comments, :user_id, false
  end

  def down
    remove_reference :comments, :user
  end
end
