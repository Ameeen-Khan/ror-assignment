FactoryBot.define do
  factory :blog do
    title { Faker::Book.title }
    body  { Faker::Lorem.paragraph }
    published { false }
    association :user
  end
end
