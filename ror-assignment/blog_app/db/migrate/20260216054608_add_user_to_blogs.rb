class AddUserToBlogs < ActiveRecord::Migration[8.1]
  def up
    # 1. Add column as nullable first
    add_reference :blogs, :user, null: true, foreign_key: true

    # 2. Assign existing blogs to the first user
    first_user = User.first
    if first_user
      Blog.where(user_id: nil).update_all(user_id: first_user.id)
    end

    # 3. Now enforce NOT NULL
    change_column_null :blogs, :user_id, false
  end

  def down
    remove_reference :blogs, :user
  end
end
