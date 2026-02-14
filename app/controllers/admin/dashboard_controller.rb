class Admin::DashboardController < ApplicationController
  layout 'admin'
  before_action :authenticate_user! # Ensure admin only
  before_action :require_admin

  def index
    @total_products = Product.count
    @total_orders = Order.count
    @total_revenue = Order.where(status: :paid).sum(:total_price)
    @recent_orders = Order.includes(:user).limit(10).order(created_at: :desc)
    @online_users = User.where("last_seen_at > ?", 5.minutes.ago)
    @query = params[:query]

    if @query.present?
      # 1. Search Products by name
      @search_products = Product.where("name LIKE ?", "%#{@query}%")

      # 2. Search Clients by username or email
      @search_clients = User.where("username LIKE ? OR email LIKE ?", "%#{@query}%", "%#{@query}%")

      # 3. Search Orders by ID or Client Name
      # Note: We include orders belonging to the clients found above
      client_ids = @search_clients.pluck(:id)
      @search_orders = Order.where("id::text LIKE ? OR user_id IN (?)", "%#{@query}%", client_ids)
    else
      @recent_orders = Order.order(created_at: :desc).limit(3)
    end
  end

  private  
  def require_admin
    redirect_to root_path, alert: 'Access denied' unless current_user.admin?
  end
end