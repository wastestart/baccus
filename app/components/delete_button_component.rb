# frozen_string_literal: true

class DeleteButtonComponent < ApplicationComponent
  private attr_reader :path, :confirm_message, :id
  
  def initialize(path, confirm_message: "Are you sure?", id: nil)
    @path = path
    @confirm_message = confirm_message
    @id = id
  end
end
