# frozen_string_literal: true

class Tables::HeaderComponent < ApplicationComponent
  include Tables::CellClasses

  attr_reader :title, :align, :small_visible, :tight

  def initialize(title = nil, align: :left, small_visible: true, tight: false)
    @title = title
    @align = align
    @small_visible = small_visible
    @tight = tight
  end

  def call
    tag.th title || content, scope: "col",
      class: class_names("text-xs font-medium text-gray-500 uppercase tracking-wider", padding_class, align_class, small_visible_class)
  end

  private

  def padding_class
    @tight ? "px-1 py-1" : "px-3 py-2"
  end
end