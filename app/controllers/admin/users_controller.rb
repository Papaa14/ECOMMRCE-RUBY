class Admin::UsersController < ApplicationController
  layout 'admin'
  before_action :authenticate_user! # Make sure to implement an 'admin?' check here too

  def index
    @users = User.order(last_seen_at: :desc)
    
    # Logic for the dashboard stats
    @online_count = User.where("last_seen_at > ?", 5.minutes.ago).count
  end
end