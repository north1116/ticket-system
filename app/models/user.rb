class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :books

  validates :email_address, :name, presence: true

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
