# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "::: Start seed data"
User.create!( email_address: "test@example.com", password: "1234", password_confirmation: "1234", name: "tester1")
User.create!( email_address: "test2@example.com", password: "1234", password_confirmation: "1234", name: "tester2")

puts "::: Finish seed data"