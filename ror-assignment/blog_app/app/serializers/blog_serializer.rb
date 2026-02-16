class BlogSerializer < ActiveModel::Serializer
  attributes :id, :title, :body, :published

  belongs_to :user
  has_many :comments
end
