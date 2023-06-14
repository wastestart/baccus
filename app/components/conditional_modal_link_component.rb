# frozen_string_literal: true

class ConditionalModalLinkComponent < ApplicationComponent
  private attr_reader :title, :path, :id

  def initialize(title, path, id: nil)
    @title = title
    @path = path
    @id = id
  end

  def call
    if @path == "#"
      content_tag :p, title
    else 
      link_to title, path, class: classes, data: { action: "click->modal#open", turbo_stream: "" }, id: id
    end
  end

  private

  def classes
    "block"
  end
end
