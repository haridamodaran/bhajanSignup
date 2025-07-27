class SatsangsController < ApplicationController
  before_action :authenticate_user!
  def edit
    @satsang = Satsang.find(params[:id])
  end

  def update
    @satsang = Satsang.find(params[:id])
    if @satsang.update(satsang_params)
      redirect_to @satsang, notice: 'Satsang was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  def show
    @satsang = Satsang.find(params[:id])
  end
  def index
    @satsangs = Satsang.all
  end

  def new
    @satsang = Satsang.new
  end

  def create
    @satsang = Satsang.new(satsang_params)
    if @satsang.save
      redirect_to @satsang, notice: 'Satsang was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  # ...existing actions...

  private

  def satsang_params
    params.require(:satsang).permit(:event_date, :location, :notes, :audio_recording)
  end
end
