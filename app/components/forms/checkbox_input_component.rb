# frozen_string_literal: true

class Forms::CheckboxInputComponent < Forms::BaseComponent
  attr_reader :label, :oninput, :classes, :supress_label, :read_only, :include_hidden
  
  def initialize(form, field, classes: nil, label: nil, oninput: nil, supress_label: false, read_only: false, include_hidden: true)
    @label = label
    @oninput = oninput
    @classes = classes
    @supress_label = supress_label
    @read_only = read_only
    @include_hidden = include_hidden
    super(form, field)
  end
end
