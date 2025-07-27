class CreateSatsangs < ActiveRecord::Migration[8.0]
  def change
    create_table :satsangs do |t|
      t.datetime :event_date
      t.string :location
      t.text :notes

      t.timestamps
    end
  end
end
