class AddDateToUserSongs < ActiveRecord::Migration[8.0]
  def change
    add_column :user_songs, :date, :date
  end
end
