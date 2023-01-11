# frozen_string_literal: true

class Forms::LabelComponent < ApplicationComponent
  def initialize(title:, classes: nil)
    @title = title
    @classes = classes
  end

  def call
    content_tag :label, @title, class: "#{@classes} block text-sm font-medium text-gray-700"
  end
end
