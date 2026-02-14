class Order < ApplicationRecord
    belongs_to :user
    has_many :order_items, dependent: :destroy

    enum :status, { pending: 0, paid: 1, delivered: 2, cancelled: 3 }
    enum :payment_method, { cash: 0, pay_on_delivery: 1 }
end
