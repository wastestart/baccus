# frozen_string_literal: true

class LinkIconComponent < ApplicationComponent
  private attr_reader :path, :data

  renders_one :icon_path

  def initialize(path:, data: nil)
    @path = path
    @data = data
  end
end
