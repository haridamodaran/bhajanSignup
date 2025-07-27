class RemoveChoiceFieldsFromUserSongs < ActiveRecord::Migration[8.0]
  def change
    remove_column :user_songs, :first_choice, :boolean
    remove_column :user_songs, :second_choice, :boolean
  end
end
