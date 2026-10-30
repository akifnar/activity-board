class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      reset_session
      session[:user_id] = @user.id
      redirect_to root_path, notice: t("flash.signed_up"), status: :see_other
    else
      render :new, status: :unprocessable_content
    end
  end

  def show
    @user = User.find(params[:id])
    @listings = @user.listings.order(starts_at: :desc)
  end

  private
    # activated and average_rating are managed by the app, never by the user
    def user_params
      params.expect(user: %i[email password password_confirmation department about])
    end
end
