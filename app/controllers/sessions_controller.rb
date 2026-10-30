class SessionsController < ApplicationController
  rate_limit to: 10, within: 3.minutes, only: :create,
    with: -> { redirect_to new_session_path, alert: t("flash.too_many_attempts"), status: :see_other }

  def new
  end

  def create
    user = User.authenticate_by(email: params[:email].to_s, password: params[:password].to_s)

    if user
      # A new session id prevents session fixation
      reset_session
      session[:user_id] = user.id
      redirect_to root_path, notice: t("flash.logged_in"), status: :see_other
    else
      flash.now[:alert] = t("flash.invalid_login")
      render :new, status: :unprocessable_content
    end
  end

  def destroy
    reset_session
    redirect_to root_path, notice: t("flash.logged_out"), status: :see_other
  end
end
