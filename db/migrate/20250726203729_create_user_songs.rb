class CreateUserSongs < ActiveRecord::Migration[8.0]
  def change
    create_table :user_songs do |t|
      t.references :user, null: false, foreign_key: true
      t.references :song, null: false, foreign_key: true
      t.string :key
      t.datetime :performed_at
      t.boolean :first_choice, default: false
      t.boolean :second_choice, default: false
      t.string :probable_keys
      t.boolean :in_layamritam, default: false
      t.date :date
      t.timestamps
    end
  end
end
