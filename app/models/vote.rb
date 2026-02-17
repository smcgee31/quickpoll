class Vote < ApplicationRecord
  belongs_to :poll

  validates :user_id, presence: true
  validates :option_index, presence: true, numericality: { greater_than_or_equal_to: 0}
  validates :user_id, uniqueness: { scope: :poll_id, message: "has already voted in this poll" }
  validate :valid_option_index

  private
  def valid_option_index
    return unless poll
    unless option_index < poll.options.length
      errors.add(:option_index, "is not a valid option")
    end
  end
end
