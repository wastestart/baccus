# frozen_string_literal: true

class ShowContainerComponent < ApplicationComponent
  attr_reader :title, :sub_title, :back_path

  def initialize(title:, sub_title: "", back_path: nil)
    @title = title
    @sub_title = sub_title
    @back_path = back_path
  end
end
