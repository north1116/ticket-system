class Book < ApplicationRecord
    belongs_to :user
    belongs_to :event

    has_many :tickets
    has_many :seats, through: :tickets
end
