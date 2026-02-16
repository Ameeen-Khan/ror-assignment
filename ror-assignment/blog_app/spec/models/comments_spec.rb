require "rails_helper"

RSpec.describe Comment, type: :model do
  describe "associations" do
    it "belongs to blog" do
      comment = build(:comment)
      expect(comment.blog).to be_present
    end
  end

  describe "validations" do
    it "is valid with valid attributes" do
      expect(build(:comment)).to be_valid
    end

    it "is invalid without body" do
      comment = build(:comment, body: nil)
      expect(comment).not_to be_valid
    end
  end
end
