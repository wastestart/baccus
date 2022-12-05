# frozen_string_literal: true

class MenuGroupItemComponent < ApplicationComponent
  attr_reader :title, :path, :link_classes, :data

  def initialize(title:, path:, link_classes: nil, data: nil)
    @title = title
    @path = path
    @link_classes = link_classes
    @data = data
  end

  def call 
    link_to title, path, class: classes, data: data
  end

  private

  def classes
    "#{link_classes} #{active_class} group flex w-full items-center rounded-md py-2 pl-14 pr-2 text-sm font-medium"
  end

  def active_class 
    request.path.start_with?(path) ? "bg-gray-100 text-gray-900" : "text-gray-600 hover:bg-gray-50 hover:text-gray-900"
  end
end
