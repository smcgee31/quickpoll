FactoryBot.define do
  factory :poll do
    lti_registration { nil }
    context_id { "MyString" }
    creator_id { "MyString" }
    question { "MyText" }
    options { "" }
  end
end
