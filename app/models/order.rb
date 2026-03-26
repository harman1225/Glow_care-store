class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items

  enum status: { new: 0, paid: 1, shipped: 2 }
end