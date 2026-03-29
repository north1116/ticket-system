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

event = Event.create!(event_name: "Morning concert", event_date: DateTime.now() + 3.days, capacity: ("A".."D").to_a.count * 10)
event2 = Event.create!(event_name: "New Year concert", event_date: DateTime.new(2027, 1, 31, 20, 0, 0), capacity: ("A".."Z").to_a.count * 10)

("A".."D").each do |row|
  (1..10).each do |num|
    Seat.create!(
      event: event,
      row: row,
      number: num,
      seat_code: "#{row}#{num}"
    )
  end
end

("A".."Z").each do |row|
  (1..10).each do |num|
    Seat.create!(
      event: event2,
      row: row,
      number: num,
      seat_code: "#{row}#{num}"
    )
  end
end

puts "::: Finish seed data"