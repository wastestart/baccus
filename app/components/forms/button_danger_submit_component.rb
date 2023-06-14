# frozen_string_literal: true

class Forms::ButtonDangerSubmitComponent < ApplicationComponent
  attr_reader :text, :button_classes, :id

  def initialize(text: nil, button_classes: nil, id: nil)
    @text = text || "Danger"
    @button_classes = button_classes
    @id = id
  end
end
