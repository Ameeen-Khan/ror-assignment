require "rails_helper"

RSpec.describe "Blogs API", type: :request do
  describe "GET /blogs" do
    before do
      create_list(:blog, 3, published: true)
      create_list(:blog, 2, published: false)
    end

    it "returns only published blogs" do
      get "/blogs"

      expect(response).to have_http_status(:ok)

      json = JSON.parse(response.body)

      expect(json.length).to eq(3)
    end
  end

  describe "POST /blogs" do
    let(:user) { create(:user) }
    let(:blog_params) { { blog: { title: "New Blog", body: "New Body", published: true } } }

    context "when logged in" do
      before { sign_in user }

      it "creates a blog associated with the current user" do
        expect {
          post "/blogs", params: blog_params
        }.to change(Blog, :count).by(1)

        expect(Blog.last.user).to eq(user)
      end
    end

    context "when not logged in" do
      it "redirects to the login page" do
        post "/blogs", params: blog_params
        expect(response).to redirect_to(new_user_session_path)
      end
    end
  end
end
