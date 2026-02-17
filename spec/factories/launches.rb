FactoryBot.define do
  factory :launch do
    lti_registration { nil }
    user_id { "MyString" }
    context_id { "MyString" }
    resource_link_id { "MyString" }
    roles { "MyText" }
    name { "MyString" }
    email { "MyString" }
    given_name { "MyString" }
    family_name { "MyString" }
    launch_data { "" }
  end
end
