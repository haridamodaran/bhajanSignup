
class UserSong < ApplicationRecord
  belongs_to :user
  belongs_to :song
  has_one_attached :audio_recording

  # Optional: validations for new fields
  validates :probable_keys, length: { maximum: 100 }, allow_blank: true
  # :date is now a field
end
