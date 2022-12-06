# frozen_string_literal: true

class Tables::CheckboxCellComponent < ApplicationComponent
  private attr_reader :checked

  def initialize(checked)
    @checked = checked
  end

  def check_state 
    checked ? "checked" : "unchecked"
  end
end
