# frozen_string_literal: true

# Fields not linked to Active Record models
# for example see batch schedule new form 
class Forms::SymbolFieldInputComponent < ApplicationComponent
  attr_reader :form, :label
  renders_one :input

  def initialize(form, label: nil)
    @form = form
    @label = label
  end

  def label_classes
    "block text-sm font-medium text-gray-700" 
  end
end
