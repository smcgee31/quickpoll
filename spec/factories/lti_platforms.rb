FactoryBot.define do
  factory :lti_platform do
    issuer { "MyString" }
    name { "MyString" }
    auth_endpoint { "MyString" }
    token_endpoint { "MyString" }
    jwks_uri { "MyString" }
  end
end
