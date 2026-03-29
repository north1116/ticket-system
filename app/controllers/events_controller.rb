class EventsController < ApplicationController
    before_action :current_user

    def index
        @events = Event.all
    end
end
