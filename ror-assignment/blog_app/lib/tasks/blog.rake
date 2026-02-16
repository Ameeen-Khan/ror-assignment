namespace :blog do
  desc "Print published and unpublished blog count"

  task count: :environment do
    published_count = Blog.where(published: true).count
    unpublished_count = Blog.where(published: false).count

    puts "Published Blogs: #{published_count}"
    puts "Unpublished Blogs: #{unpublished_count}"
  end
end
