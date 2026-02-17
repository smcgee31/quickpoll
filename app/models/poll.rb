class Poll < ApplicationRecord
  belongs_to :lti_registration
  has_many :votes, dependent: :destroy

  validates :context_id, presence: true
  validates :creator_id, presence: true
  validates :question, presence: true
  validates :options, presence: true
  validate :minimum_options

  def results
    votes.group(:option_index).count
  end

  private

  def minimum_options
    errors.add(:options, "must have at least 2 options") if options.length < 2
  end
end
