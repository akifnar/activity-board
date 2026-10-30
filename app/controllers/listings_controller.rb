class ListingsController < ApplicationController
  before_action :require_login, except: %i[index show]
  before_action :set_own_listing, only: %i[edit update destroy]

  def index
    @category = params[:category].presence_in(Listing::CATEGORIES)
    listings = Listing.upcoming.includes(:user).order(:starts_at)
    listings = listings.where(category: @category) if @category
    @pagy, @listings = pagy(listings, limit: 12)
  end

  def show
    @listing = Listing.includes(:user).find(params[:id])
  end

  def new
    @listing = current_user.listings.new
  end

  def create
    @listing = current_user.listings.new(listing_params)

    if @listing.save
      redirect_to @listing, notice: t("flash.listing_created"), status: :see_other
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    if @listing.update(listing_params)
      redirect_to @listing, notice: t("flash.listing_updated"), status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @listing.destroy!
    redirect_to root_path, notice: t("flash.listing_deleted"), status: :see_other
  end

  private
    # Looking up through current_user makes other people's listings a 404
    def set_own_listing
      @listing = current_user.listings.find(params[:id])
    end

    # New listings always start open; status can only change when editing
    def listing_params
      fields = %i[title description category starts_at ends_at location capacity]
      fields << :status if action_name == "update"
      params.expect(listing: fields)
    end
end
