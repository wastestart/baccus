# frozen_string_literal: true

class IndexContainerComponent < ApplicationComponent
  #include Ransack::Helpers::FormHelper 
  attr_reader :title, :sub_title, :query, :search_field_name, :frame, :active_filter, :new_path

  def initialize(title:, frame:, query:, search_field_name:, new_path: nil, sub_title: "", active_filter: true)
    @title = title
    @sub_title = sub_title
    @query = query
    @search_field_name = search_field_name
    @frame = frame
    @active_filter = active_filter
    @new_path = new_path
  end
end
