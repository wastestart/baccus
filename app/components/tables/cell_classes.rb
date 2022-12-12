# frozen_string_literal: true

module Tables::CellClasses
  def small_visible_class
    small_visible == true ? "" : "hidden md:table-cell"
  end
  
  def align_class
    align == :right ? "text-right" : "text-left"
  end

  def padding_class
    tight == true ? "" : "px-6 py-2"
  end
end