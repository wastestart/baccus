# frozen_string_literal: true

class Tables::CellComponent < ApplicationComponent
  include Tables::CellClasses

  private attr_reader :primary, :align, :small_visible

  def initialize(primary: false, align: :left, small_visible: true)
    @primary = primary
    @align = align
    @small_visible = small_visible
  end

  def call
    tag.td content, class: class_names("px-6 py-2 whitespace-nowrap text-sm", align_class, small_visible_class, {
      "font-medium text-gray-900": primary,
      "text-gray-500": !primary
    })
  end
end