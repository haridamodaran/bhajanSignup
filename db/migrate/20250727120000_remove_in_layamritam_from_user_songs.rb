class RemoveInLayamritamFromUserSongs < ActiveRecord::Migration[7.1]
  def change
    remove_column :user_songs, :in_layamritam, :boolean
  end
end
