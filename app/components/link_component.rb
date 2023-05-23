# frozen_string_literal: true

class LinkComponent < ApplicationComponent
  private attr_reader :title, :path, :data, :id

  def initialize(title, path, data: nil, id: nil)
    @title = title
    @path = path
    @data = data
    @id = id
  end

  def call
    link_to title, path, class: classes, data: data, id: id
  end

  private

  def classes
    "font-medium text-blue-600 hover:text-blue-500"
  end
end
