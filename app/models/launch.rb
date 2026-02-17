class Launch < ApplicationRecord
  belongs_to :lti_registration

  validates :user_id, presence: true

  def instructor?
    instructor_roles = [
      'http://purl.imsglobal.org/vocab/lis/v2/membership#Instructor',
      'http://purl.imsglobal.org/vocab/lis/v2/institution/person#Administrator',
    ]
    (roles & instructor_roles).any?
  end

  def learner?
    roles.include?('http://purl.imsglobal.org/vocab/lis/v2/membership#Learner')
  end
end
