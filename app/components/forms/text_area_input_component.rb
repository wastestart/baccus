# frozen_string_literal: true

class Forms::TextAreaInputComponent < Forms::BaseComponent
  private attr_reader :cols, :rows

  def initialize(form, field, cols: nil, rows: nil, required: false)
    super(form, field)
    @cols = cols
    @rows = rows
    @required = required
  end

  def call
    form.text_area(field, class: input_class, cols:, rows:, required: @required)
  end

  private

  def input_class
    "#{@classes} disabled:bg-gray-200 relative block appearance-none rounded-md #{width_class} border border-gray-300 px-2 py-1 text-gray-900 placeholder-gray-500 focus:z-10 focus:border-indigo-500 focus:outline-none focus:ring-indigo-500 sm:text-sm"
  end

  def width_class
    @classes&.include?("w-") ? "" : "w-full"
  end  
end
