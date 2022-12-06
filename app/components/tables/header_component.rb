# frozen_string_literal: true

class Tables::HeaderComponent < ApplicationComponent
  include Tables::CellClasses

  attr_reader :title, :align, :small_visible

  def initialize(title = nil, align: :left, small_visible: true)
    @title = title
    @align = align
    @small_visible = small_visible
  end

  def call
    tag.th title || content, scope: "col",
      class: class_names("px-6 py-3 text-xs font-medium text-gray-500 uppercase tracking-wider", align_class, small_visible_class)
  end
end