FactoryBot.define do
  factory :vote do
    poll { nil }
    user_id { "MyString" }
    option_index { 1 }
  end
end
