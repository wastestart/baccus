# frozen_string_literal: true

class Tables::CellComponent < ApplicationComponent
  include Tables::CellClasses

  private attr_reader :primary, :align, :small_visible, :tight, :col_span, :classes, :background_class, :toggle, :toggle_initial_state

  def initialize(primary: false, align: :left, small_visible: true, tight: false, col_span: 1, classes: nil, background_class: nil, toggle: false, toggle_initial_state: "")
    @primary = primary
    @align = align
    @small_visible = small_visible
    @tight = tight
    @col_span = col_span
    @classes = classes
    @background_class = background_class || ""  
    @toggle = toggle
    @toggle_initial_state = toggle_initial_state
    @small_visible = true if toggle # always show if toggle on
  end

  def call
    tag.td content, colspan: col_span, class: class_names("whitespace-nowrap text-sm", background_class, padding_class, align_class, small_visible_class, toggle_initial_state, classes, {
      "font-medium text-gray-900": primary,
      "text-gray-500": !primary
    }), data: data
  end

  private

  def data
    {"toggle-target": 'toggleable'} if toggle
  end
end