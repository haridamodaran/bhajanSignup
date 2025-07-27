class AddSignupFieldsToUserSongs < ActiveRecord::Migration[8.0]
  def change
    add_column :user_songs, :first_choice, :boolean
    add_column :user_songs, :second_choice, :boolean
    add_column :user_songs, :probable_keys, :string
    add_column :user_songs, :in_layamritam, :boolean
  end
end
