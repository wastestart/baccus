# frozen_string_literal: true

class Tables::CellToggleRowButtonComponent < ApplicationComponent
  attr_reader :toggle_id, :cache

  def initialize(toggle_id:, cache: false)
    @toggle_id = toggle_id
    @cache = cache

    @show = Current.user.get_toggle_setting(@toggle_id) if @cache
  end

  def toggle_show_id
    "toggle_show_button_#{@toggle_id}"
  end

  def toggle_hide_id
    "toggle_hide_button_#{@toggle_id}"
  end

  def initial_show_state
    @show ? "hidden" : ""
  end

  def initial_hide_state
    @show ? "" : "hidden"
  end

  def toggle_button_path 
    @cache ? user_toggles_path(Current.user, {key: @toggle_id}) : user_toggles_path(Current.user) # supply with no key to not cache
  end
end
