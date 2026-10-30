class ProfilesController < ApplicationController
  before_action :require_login

  def edit
    @user = current_user
  end

  def update
    @user = current_user

    if @user.update(profile_params)
      redirect_to @user, notice: t("flash.profile_updated"), status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  private
    def profile_params
      params.expect(user: %i[department about])
    end
end
