class LtiRegistration < ApplicationRecord
  belongs_to :lti_deployment
  has_many :launches, dependent: :destroy
  has_many :polls, dependent: :destroy
  has_one :lti_platform, through: :lti_deployment

  validates :client_id, presence: true, uniqueness: true
  validates :public_key, presence: true
  validates :private_key, presence: true
  validates :tool_name, presence: true
end
