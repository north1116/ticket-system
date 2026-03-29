# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version
ruby 3.4.9

* System dependencies
required mysql for mysql2 gem
using linux or MacOS to run project (for window you need to install WSL to use ubuntu)

* Configuration
for window install wsl first
wsl --install --distribution Ubuntu-24.04

install ruby using following command (ref: https://www.ruby-lang.org/en/documentation/installation/)
sudo apt-get install ruby-full

install rails
sudo apt update
sudo apt install build-essential rustc libssl-dev libyaml-dev zlib1g-dev libgmp-dev git
curl https://mise.run | sh
echo 'eval "$(~/.local/bin/mise activate)"' >> ~/.bashrc
source ~/.bashrc
mise use -g ruby@3

install mysql
sudo apt install mysql-server
sudo systemctl start mysql.service

then in cmd that you cd to this repo run
bundle install




* Database creation
after that create .env file add set mysql user name and password as env-example.txt file
DATABASE_USERNAME is your database usermane
DATABASE_PASSWORD is your password

then run
rails db:create
rails db:migrate

* Database initialization
rails db:reset 
<!-- or -->
rails db:seed

after initialization
start server run rails s
and then access http://localhost:3000/ and login with email and password that following seed.rb file


* Handle concurrency
in this project I handle concurrency using transaction (ActiveRecord::Base.transaction) and then I lock Seat record that user selected to prevent other update (the lock will release after finish book ticket)

* Improvement
if I still have more time than this. here is what I think my code can improve.
- User Interface to be more user friendly
- User register and admin page to add edit or remove user
- Make interface of Events, seats management (to create new event and append seat number, code or auto generate)
- change autherize gem to use devise
- make interface and logic that can delete booked ticket
- more validate logic (if it needed)
