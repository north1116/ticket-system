class DashboardController < ApplicationController

    allow_unauthenticated_access only: :home
    def home
        redirect_to dashboard_path if authenticated?
    end

    def index
        redirect_to new_session_path unless authenticated?
    end
end
