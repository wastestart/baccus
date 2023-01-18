# frozen_string_literal: true

class LogoComponent < ApplicationComponent

    def call
      image_tag "scheduler_logo_250_240.png", class: "mx-auto h-12 w-auto", alt: "Baccus"
    end
  end