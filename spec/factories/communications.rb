FactoryBot.define do
  factory :communication do
    client { nil }
    communication_type { 1 }
    status { 1 }
    content { "MyText" }
  end
end
