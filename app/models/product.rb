class Product < ApplicationRecord
  belongs_to :user
  has_many :orders, dependent: :destroy

  scope :available, -> { where("stock > 0") }
  scope :by_category, ->(category) { where(category: category) }
  scope :expensive, -> { where("price > 1000") }

end
