class Event < ApplicationRecord
  has_many :books
  has_many :seats
  has_many :tickets, through: :seats

  validates :event_name, :event_date, presence: true

  def remaining_seat_count
    return seats.count - tickets.count
  end
end
