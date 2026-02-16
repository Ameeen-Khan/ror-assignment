class Blog < ApplicationRecord
  belongs_to :user
  after_create :schedule_publish

  has_many :comments, dependent: :destroy

  validates :title, presence: true
  validates :body, presence: true
  validates :user, presence: true

  scope :published, -> { where(published: true) }
  
  private

  def schedule_publish
    PublishBlogJob.set(wait: 1.minute).perform_later(self.id)
  end
end
