class Listing < ApplicationRecord
  CATEGORIES = %w[
    sports
    study
    project
    social
    games
    music
    arts
    travel
    volunteering
    other
  ].freeze

  TITLE_MAX_LENGTH = 50
  DESCRIPTION_MAX_LENGTH = 250
  LOCATION_MAX_LENGTH = 100
  CAPACITY_RANGE = 1..30

  belongs_to :user

  # Stored as the string itself (e.g. "sports"); validate: true turns an unknown value into a validation error.
  enum :category, CATEGORIES.index_with(&:itself), prefix: true, validate: { allow_nil: true }

  enum :status, {
    open: 0,        # açık
    occupied: 1,    # dolu
    cancelled: 2,   # iptal
    completed: 3    # bitti
  }, validate: true

  scope :upcoming, -> { open.where(ends_at: Time.current..) }

  validates :title, presence: true, length: { maximum: TITLE_MAX_LENGTH }
  validates :description, presence: true, length: { maximum: DESCRIPTION_MAX_LENGTH }
  validates :category, presence: true
  validates :starts_at, :ends_at, presence: true
  validates :location, length: { maximum: LOCATION_MAX_LENGTH }
  validates :capacity, numericality: { only_integer: true, in: CAPACITY_RANGE }
  validate :ends_after_starts

  private
    def ends_after_starts
      return if starts_at.blank? || ends_at.blank?

      errors.add(:ends_at, :before_start) if ends_at <= starts_at
    end
end
