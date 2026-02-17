class LtiDeployment < ApplicationRecord
  belongs_to :lti_platform
  has_many :lti_registrations, dependent: :destroy

  validates :deployment_id, presence: true, uniqueness: { scope: :lti_platform_id }
end
