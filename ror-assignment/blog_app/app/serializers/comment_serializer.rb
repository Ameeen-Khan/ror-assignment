class CommentSerializer < ActiveModel::Serializer
  attributes :id, :body, :blog_id
  belongs_to :user
end

