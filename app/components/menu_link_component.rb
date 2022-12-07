# frozen_string_literal: true

class MenuLinkComponent < ApplicationComponent
  private attr_reader :title, :path, :link_classes, :data

  renders_one :icon_path

  def initialize(title:, path:, link_classes: nil, data: nil)
    @title = title
    @path = path
    @link_classes = link_classes
    @data = data
  end

  private

  def classes
    "#{link_classes} #{active_class} group flex items-center px-2 py-2 text-base font-medium rounded-md"
  end

  def active_class 
    request.path.start_with?(path) ? "bg-gray-100 text-gray-900" : "text-gray-600 hover:bg-gray-50 hover:text-gray-900"
  end
end
