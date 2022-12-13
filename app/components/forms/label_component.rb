# frozen_string_literal: true

class Forms::LabelComponent < ApplicationComponent
  def initialize(title:)
    @title = title
  end

  def call
    content_tag :label, @title, class: "block text-sm font-medium text-gray-700"
  end
end
