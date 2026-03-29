class Book < ApplicationRecord
    belongs_to :user
    belongs_to :event

    has_many :tickets
    has_many :seats, through: :tickets
    # validates :ticket_quantity, presence: true, length: { minimum: 1 }
end
