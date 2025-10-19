class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product
  enum currency: [ "USD", "TRY" ]
end
