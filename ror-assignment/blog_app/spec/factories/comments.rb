FactoryBot.define do
  factory :comment do
    body { Faker::Lorem.sentence }
    association :blog, published: true
    association :user
  end
end
