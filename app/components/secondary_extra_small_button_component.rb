# frozen_string_literal: true

class SecondaryExtraSmallButtonComponent < ApplicationComponent
  private attr_reader :title, :path, :data

  def initialize(path:, title:, data: nil)
    @title = title
    @path = path
    @data = data
  end

  def call
    link_to title, path, class: classes, data: data
  end

  private

  def classes
    "rounded-md border border-gray-300 bg-white #{padding_classes} text-sm font-medium text-gray-700 shadow-sm hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-indigo-500 focus:ring-offset-2"
  end

  def padding_classes
    "px-1 py-1"
   end
end
