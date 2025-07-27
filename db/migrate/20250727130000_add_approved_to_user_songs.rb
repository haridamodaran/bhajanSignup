class AddApprovedToUserSongs < ActiveRecord::Migration[8.0]
  def change
    add_column :user_songs, :approved, :boolean, default: false
  end
end
