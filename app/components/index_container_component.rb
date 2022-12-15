# frozen_string_literal: true

class IndexContainerComponent < ApplicationComponent
  attr_reader :title, :sub_title, :new_path, :new_modal_path

  renders_one :search_form
  renders_one :actions
  
  def initialize(title:, new_path: nil, new_modal_path: nil, sub_title: "")
    @title = title
    @sub_title = sub_title
    @new_path = new_path
    @new_modal_path = new_modal_path
  end
end
