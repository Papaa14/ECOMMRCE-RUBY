class Product < ApplicationRecord
    validates :name, presence: true
    validates :price, numericality: { greater_than_or_equal_to: 0 } 
    validates :stock_quantity, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
    validates :description, length: { maximum: 1000 }
    has_many_attached :images
end
