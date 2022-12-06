# frozen_string_literal: true

class TypeIndexContainerComponent < ApplicationComponent
  include Ransack::Helpers::FormHelper 
  attr_reader :title, :sub_title, :frame, :active_filter

  def initialize(title:, frame:, sub_title: "", active_filter: true)
    @title = title
    @sub_title = sub_title
    @frame = frame
    @active_filter = active_filter
  end
end
