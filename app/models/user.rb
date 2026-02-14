class User < ApplicationRecord
  has_one :cart, dependent: :destroy
  after_create :create_user_cart

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, { user: 0, admin: 1 }
  def admin?
    role == 'admin'
  end

  def cart_count
    cart ? cart.cart_items.sum(:quantity) : 0
  end
  
  private

  def create_user_cart
    create_cart
  end

  has_one_attached :avatar
    # app/models/user.rb
def dynamic_avatar
  if avatar.attached?
    # This generates a URL for your uploaded Active Storage image
    Rails.application.routes.url_helpers.polymorphic_url(avatar, only_path: true)
  else
    # This generates the cool GitHub-style avatar from DiceBear
    "https://api.dicebear.com/7.x/avataaars/svg?seed=#{self.email}"
  end
end
end
