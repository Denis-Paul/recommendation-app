class Product < ApplicationRecord
    enum currency: [ "USD", "TRY" ]
end
