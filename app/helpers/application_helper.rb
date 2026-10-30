module ApplicationHelper
  def category_label(category)
    t("listing.categories.#{category}")
  end

  def status_label(status)
    t("listing.statuses.#{status}")
  end

  def department_label(department)
    department.upcase
  end

  def listing_time_range(listing)
    start_text = l(listing.starts_at, format: :listing)

    if listing.starts_at.to_date == listing.ends_at.to_date
      "#{start_text} – #{l(listing.ends_at, format: :clock)}"
    else
      "#{start_text} – #{l(listing.ends_at, format: :listing)}"
    end
  end
end
