
class PracticesController < ApplicationController
  # ...existing actions...

  private

  def practice_params
    params.require(:practice).permit(:scheduled_at, :location, :notes, :audio_recording)
  end
end
