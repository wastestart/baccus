# frozen_string_literal: true

class ShowContainerComponent < ApplicationComponent
  attr_reader :title, :sub_title, :back_path, :additional_title

  def initialize(title:, sub_title: "", back_path: nil, additional_title: nil)
    @title = title
    @sub_title = sub_title
    @back_path = back_path
    @additional_title = additional_title
  end
end
