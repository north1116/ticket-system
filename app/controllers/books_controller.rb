class BooksController < ApplicationController
  before_action :current_user, only: [:new, :create, :index]

  def new
    @event = Event.find(params[:event_id])
    @book = Book.new

    # set default value
    @book.booker_email = @current_user.email_address
    # @book.book_quantity = 1
    @seats = @event.seats.order(:row, :number)
    @booked_seat_ids = Ticket.where(event_id: @event.id).pluck(:seat_id)
    @book.event = @event
  rescue ActiveRecord::RecordNotFound
    redirect_to events_path, alert: "record not found"
  end

  def create
    @event = Event.find(params[:event_id])
    @book = @event.books.build(book_params)
    @book.user = @current_user

    ActiveRecord::Base.transaction do
      if params[:seat_ids].nil? || params[:seat_ids].count == 0
        raise "required at least 1 seat"
      end

      seats = Seat.lock.where(id: params[:seat_ids], event_id: @event.id)

      # check if all seats exist
      if seats.size != params[:seat_ids].size
        raise "Some seats not found"
      end

      # check if already booked
      already_booked = Ticket.where(seat_id: seats.pluck(:id)).exists?
      raise "Seat already booked" if already_booked

      # create booking
      if @book.save
        seats.each do |seat|
          Ticket.create!(
            book: @book,
            seat: seat,
            event: @event
          )
        end
      end
    end
    redirect_to @book, notice: "Booking created"
  rescue => e
    redirect_to new_event_book_path(@event), alert: e.message
  end

  def show
    @book = Book.find(params[:id])

    @event = @book.event
    @book_user = @book.user
    @seats = @book.seats
  rescue ActiveRecord::RecordNotFound
    redirect_to books_path, alert: "record not found"
  end

  def index
    @books = Book.where(user_id: @current_user.id)

  end

  private
  def book_params
    params.require(:book).permit(:booker_email)
  end
end
