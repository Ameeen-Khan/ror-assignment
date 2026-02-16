class PublishBlogService
  def initialize(blog)
    @blog = blog
  end

  def call
    if @blog.published?
      false
    else
      @blog.update(published: true)
    end
  end
end
