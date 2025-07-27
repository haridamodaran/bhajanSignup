class CreatePractices < ActiveRecord::Migration[8.0]
  def change
    create_table :practices do |t|
      t.datetime :scheduled_at
      t.string :location
      t.text :notes

      t.timestamps
    end
  end
end
