# frozen_string_literal: true

class Forms::ButtonSubmitComponent < ApplicationComponent
  attr_reader :text, :button_classes, :id

  def initialize(text: nil, button_classes: nil, id: nil)
    @text = text || "Save"
    @button_classes = button_classes
    @id = id
  end
end