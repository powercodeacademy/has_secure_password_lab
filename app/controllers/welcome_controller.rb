class WelcomeController < ApplicationController
  before_action :require_login

  def home
    @user = User.find(current_user_id)
  end
  
  private

  def require_login
    redirect_to login_path unless current_user_id
  end
end
