# frozen_string_literal: true

class Tables::RowComponent < ApplicationComponent
  include Turbo::StreamsHelper
  attr_reader :row_id, :broadcastable, :toggle_id
  renders_many :cells, Tables::CellComponent

  def initialize(hidden: false, toggable: false, row_id: nil, toggle_id: nil, broadcastable: false)
    @hidden = hidden
    @toggable = toggable
    @row_id = row_id
    @toggle_id = toggle_id
    @broadcastable = broadcastable
  end

  def classes
    @hidden ? "hidden bg-gray-50" : ""
  end

  def toggable?
    @toggable
  end

  def toggle_row_id
    "toggle_#{toggle_id || row_id}"
  end
end
