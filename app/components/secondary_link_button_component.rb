# frozen_string_literal: true


class SecondaryLinkButtonComponent < ApplicationComponent
  private attr_reader :title, :path, :button_classes, :target, :small

  def initialize(path:, title:, small: false, button_classes: nil, target: nil)
    @title = title
    @path = path
    @button_classes = button_classes
    @target = target
    @small = small
  end

  def call
    link_to title, path, class: classes, target: target
  end

  private

  def classes
    "#{button_classes} flex items-center justify-center rounded-md border border-gray-200 bg-white #{padding_classes} text-base font-medium text-indigo-700 shadow-sm hover:bg-indigo-50 sm:px-8"
  end

  def padding_classes
    small ? "px-2 py-1" : "px-4 py-3" 
  end  
end
