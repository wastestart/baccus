# frozen_string_literal: true

class PagyPaginatorComponent < ApplicationComponent
  include PagyHelper

  attr_reader :id, :pagy, :container_classes, :view_component

  def initialize(id:, pagy:,  container_classes: nil, options: {})
    @id = id
    @pagy = pagy
    @container_classes = container_classes
  end
end
