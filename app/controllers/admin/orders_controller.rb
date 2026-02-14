class Admin::OrdersController < ApplicationController
  layout 'admin'
  before_action :authenticate_user!
  before_action :require_admin

  def index
    @orders = Order.includes(:user).order(created_at: :desc)
  end

  def stk_push
    @order = Order.find(params[:id])
    # Add M-Pesa STK push logic here
    redirect_to admin_orders_path, notice: 'Payment request sent'
  end

  private

  def require_admin
    redirect_to root_path, alert: 'Access denied' unless current_user.admin?
  end
end
