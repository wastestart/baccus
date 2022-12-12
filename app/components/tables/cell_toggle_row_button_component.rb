# frozen_string_literal: true

class Tables::CellToggleRowButtonComponent < ApplicationComponent

  def initialize(toggle_id:)
    @toggle_id = toggle_id
  end

  def toggle_show_id
    "toggle_show_button_#{@toggle_id}"
  end

  def toggle_hide_id
    "toggle_hide_button_#{@toggle_id}"
  end  
end
