require "faker"

Comment.destroy_all
Blog.destroy_all

10.times do
  blog = Blog.create!(
    title: Faker::Book.title,
    body: Faker::Lorem.paragraph,
    published: true
  )

  3.times do
    blog.comments.create!(
      body: Faker::Lorem.sentence
    )
  end
end

10.times do
  Blog.create!(
    title: Faker::Book.title,
    body: Faker::Lorem.paragraph,
    published: false
  )
end
