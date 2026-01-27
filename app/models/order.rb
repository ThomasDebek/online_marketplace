class Order < ApplicationRecord
  belongs_to :user
  belongs_to :product


  scope :recent, -> { order(created_at: :desc) }
  scope :by_user, ->(user_id) { where(user_id: user_id) }
  scope :completed, -> { where(status: 'completed') }

end
