FactoryBot.define do
  factory :lti_registration do
    lti_deployment { nil }
    client_id { "MyString" }
    public_key { "MyText" }
    private_key { "MyText" }
    tool_name { "MyString" }
    configuration { "" }
  end
end
