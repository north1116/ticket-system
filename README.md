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

<!-- Install dependencies -->
sudo apt install -y build-essential git curl \
  libssl-dev libreadline-dev zlib1g-dev libsqlite3-dev

<!-- Install rbenv -->
sudo apt install rbenv -y
echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
echo 'eval "$(rbenv init - bash)"' >> ~/.bashrc
source ~/.bashrc

<!-- Install Ruby 3.4.9 -->
rbenv install 3.4.9
<!-- to set global run rbenv global 3.4.9-->

<!-- install bundler and rails -->
gem install bundler
gem install rails
rbenv rehash

install mysql
sudo apt install mysql-server
sudo systemctl start mysql.service

then in cmd that you cd to this repo run
bundle install

<!-- for MacOS -->
<!-- install rbenv -->
brew update
brew install rbenv ruby-build

<!-- add shell -->
echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.zshrc
echo 'eval "$(rbenv init - zsh)"' >> ~/.zshrc
source ~/.zshrc

<!-- Install Ruby 3.4.9 -->
rbenv install 3.4.9
in case that want to set this version as global rbenv global 3.4.9

gem install bundler
gem install rails
rbenv rehash

<!-- then cd to project directory and run -->
bundle install
<!-- and instead of run using rails (rails s rails db:migrate) replace rails with bin/rails instead. -->

* Database creation
after that create .env file add set mysql user name and password as env-example.txt file
DATABASE_USERNAME is your database usermane
DATABASE_PASSWORD is your password

* Database initialization
rails db:create
rails db:migrate
rails db:reset 
<!-- or -->

after initialization
start server run rails s (in MacOS use bin/rails s)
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
