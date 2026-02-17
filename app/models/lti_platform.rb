class LtiPlatform < ApplicationRecord
  has_many :lti_deployments, dependent: :destroy

  validates :issuer, presence: true, uniqueness: true
  validates :name, presence: true
  validates :auth_endpoint, presence: true
  validates :token_endpoint, presence: true
  validates :jwks_uri, presence: true
end
