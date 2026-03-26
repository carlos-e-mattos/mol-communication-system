FactoryBot.define do
  factory :communication do
    association :client
    communication_type { :email }
    content { Faker::Lorem.sentence }
    status { :pending }
  end
end