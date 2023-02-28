# frozen_string_literal: true

class LogoComponent < ApplicationComponent

  def call
    image_tag logo_path, class: "mx-auto h-12 w-auto", alt: "Baccus"
  end

  private

  def logo_path
    if ENV.fetch("STAGING", "false") == "true"
      "calendar-time-svgrepo-com.svg"
    else
      "scheduler_logo_250_240.png"
    end
  end
end