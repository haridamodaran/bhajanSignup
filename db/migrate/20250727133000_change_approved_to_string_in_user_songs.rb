class ChangeApprovedToStringInUserSongs < ActiveRecord::Migration[8.0]
  def change
    change_column :user_songs, :approved, :string, default: 'pending'
  end
end
