class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :booker_email, null: false

      t.references :user
      t.references :event
      t.timestamps
    end
  end
end
