# frozen_string_literal: true

class LinkComponent < ApplicationComponent
  private attr_reader :title, :path, :data

  def initialize(title, path, data: nil)
    @title = title
    @path = path
    @data = data
  end

  def call
    link_to title, path, class: classes, data: data
  end

  private

  def classes
    "font-medium text-blue-600 hover:text-blue-500"
  end
end
