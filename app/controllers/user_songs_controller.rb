class UserSongsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user_song, only: [:show, :edit, :update, :destroy]

  def finalize_and_email
    unless current_user&.director?
      redirect_to user_songs_path, alert: 'Only directors can finalize and email the list.'
      return
    end
    approved_signups = UserSong.includes(:user, :song).where(approved: 'yes').order(:date)
    if approved_signups.empty?
      redirect_to user_songs_path, alert: 'No approved signups to email.'
      return
    end
    approved_signups_array = approved_signups.to_a
    User.find_each do |user|
      UserSongMailer.finalized_list_email(user, approved_signups_array).deliver_later
    end
    redirect_to user_songs_path, notice: 'Finalized list of approved signups emailed to all users.'
  end
  before_action :authenticate_user!
  before_action :set_user_song, only: [:show, :edit, :update, :destroy]

  def index
    @user_songs = UserSong.includes(:user, :song)
    if params[:date].present?
      @user_songs = @user_songs.where(date: params[:date])
    end
    if params[:approved].present?
      @user_songs = @user_songs.where(approved: params[:approved])
    end
    @user_songs = @user_songs.order(:date)
  end

  def show
  end

  def new
    @user_song = UserSong.new
  end

  def create
    song = Song.find_or_create_by(title: params[:user_song][:song_name].strip) if params[:user_song][:song_name].present?
    @user_song = current_user.user_songs.build(user_song_params)
    @user_song.song = song if song
    if @user_song.save
      redirect_to @user_song, notice: 'Song signup was successful.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    song = Song.find_or_create_by(title: params[:user_song][:song_name].strip) if params[:user_song][:song_name].present?
    @user_song.song = song if song
    if @user_song.update(user_song_params)
      redirect_to @user_song, notice: 'Song signup was updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @user_song.destroy
    redirect_to user_songs_path, notice: 'Song signup was deleted.'
  end

  private

  def set_user_song
    @user_song = UserSong.find(params[:id])
  end

  def user_song_params
    permitted = [:key, :performed_at, :probable_keys, :audio_recording, :date]
    # Only allow directors to set approved
    permitted << :approved if current_user&.director?
    params.require(:user_song).permit(permitted)
  end
end
