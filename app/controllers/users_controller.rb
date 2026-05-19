class UsersController < ApplicationController

  before_action :require_admin

  def index
    @users = User.order(:email)
  end

  def edit
    @user = User.find(params[:id])
  end

  def update
    @user = User.find(params[:id])
      if @user == current_user &&
        params[:user][:active] == "0"
      redirect_to users_path,
                alert: "You cannot deactivate yourself."
      return
      end
      if @user.update(user_params)
        redirect_to users_path,
                notice: "User updated successfully."
      else
      render :edit
      end
  end

  private

  def user_params
    params.require(:user).permit(
      :admin,
      :active
    )
  end

end
