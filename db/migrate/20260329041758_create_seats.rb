class CreateSeats < ActiveRecord::Migration[8.1]
  def change
    create_table :seats do |t|
      t.references :event, null: false, foreign_key: true

      t.string :row, null: false        # e.g. "A"
      t.integer :number, null: false    # e.g. 1
      t.string :seat_code, null: false  # e.g. "A1"
      t.timestamps
    end

    add_index :seats, [:event_id, :seat_code], unique: true
  end
end
