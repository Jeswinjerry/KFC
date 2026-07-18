class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.email = @user.email&.downcase

    if @user.save
      session[:user_id] = @user.id
      redirect_to root_path, notice: "Account created successfully. Welcome, #{@user.name}!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :code, :email, :password, :password_confirmation)
  end
end
