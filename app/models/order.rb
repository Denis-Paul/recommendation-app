class Order < ApplicationRecord
  belongs_to :customer
  enum currency: [ "USD", "TRY" ]
end
