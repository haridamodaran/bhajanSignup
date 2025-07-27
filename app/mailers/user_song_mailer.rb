class UserSongMailer < ApplicationMailer
  def finalized_list_email(user, user_songs)
    @user = user
    @user_songs = user_songs
    mail(to: @user.email, subject: 'Finalized Bhajan Signup List')
  end
end
