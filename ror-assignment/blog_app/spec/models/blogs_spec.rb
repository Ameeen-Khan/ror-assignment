require "rails_helper"

RSpec.describe Blog, type: :model do
  describe "validations" do
    it "is valid with valid attributes" do
      blog = build(:blog)
      expect(blog).to be_valid
    end

    it "is invalid without title" do
      blog = build(:blog, title: nil)
      expect(blog).not_to be_valid
    end

    it "is invalid without body" do
      blog = build(:blog, body: nil)
      expect(blog).not_to be_valid
    end
  end

  describe "scopes" do
    it "returns published blogs" do
      create(:blog, published: true)
      create(:blog, published: false)

      expect(Blog.published.count).to eq(1)
    end
  end
end
