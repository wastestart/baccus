# frozen_string_literal: true

class ExcelExportButtonComponent < ApplicationComponent
  private attr_reader :path, :button_classes, :small, :data, :target

  def initialize(path:, button_classes: nil, small: false, data: nil, target: nil)
    @path = path
    @data = data
    @target = target
  end
end
