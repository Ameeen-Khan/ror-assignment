class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :blog
  validates :blog, presence: true
  validates :user, presence: true
  validates :body, presence: true
  validate :blog_must_be_published

  private

  def blog_must_be_published
    return if blog&.published?

    errors.add(:blog, "can only be added to published blogs")
  end
end
