# frozen_string_literal: true

class Tables::TableComponent < ApplicationComponent
  attr_reader :container, :overflow

  renders_many :headers, Tables::HeaderComponent
  renders_many :rows, Tables::RowComponent

  def initialize(container: true, overflow: "overflow-x-auto")
    @container = container
    @overflow = overflow
  end
end
