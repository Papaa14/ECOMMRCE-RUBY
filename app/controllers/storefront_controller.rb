class StorefrontController < ApplicationController
  def index
    # Start with all products
    @products = Product.all

    # Filter by search query
    if params[:query].present?
      @products = @products.where("name ILIKE ?", "%#{params[:query]}%")
    end

    # Filter by Category (Men/Women)
    if params[:category].present?
      @products = @products.where(category: params[:category])
    end

    @products = @products.with_attached_images.order(created_at: :desc)
    @categories = Product.pluck(:category).uniq.compact_blank
    
    @welcome_message = "Welcome to Fafa Collection! Discover our latest arrivals."
    @exclusive_offer = "Join us today to enjoy our offers and get yourself a good look with our products!"
  end
end