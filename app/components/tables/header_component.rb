# frozen_string_literal: true

class Tables::HeaderComponent < ApplicationComponent
  include Tables::CellClasses

  attr_reader :title, :align, :small_visible, :tight, :toggle, :toggle_initial_state

  def initialize(title = nil, align: :left, small_visible: true, tight: false, toggle: false, toggle_initial_state: "")
    @title = title
    @align = align
    @small_visible = small_visible
    @tight = tight
    @toggle = toggle
    @small_visible = true if toggle # always show if toggle on
    @toggle_initial_state = toggle_initial_state
  end

  def call
    tag.th title || content, scope: "col",
      class: class_names("text-xs font-medium text-gray-500 uppercase tracking-wider whitespace-nowrap", padding_class, align_class, small_visible_class, toggle_initial_state),
      data: data
  end

  private

  def padding_class
    @tight ? "px-1 py-1" : "px-3 py-2"
  end

  def data
    {"toggle-target": "toggleable"} if toggle
  end
end
