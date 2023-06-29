# frozen_string_literal: true

class IndexContainerComponent < ApplicationComponent
  attr_reader :title, :sub_title, :new_path, :new_modal_path, :embedded, :embedded_new_modal_path, :back_path, :exportable

  renders_one :search_form
  renders_one :embedded_search_form
  renders_one :actions

  def initialize(title:, new_path: nil, new_modal_path: nil, sub_title: "", embedded: false, embedded_new_modal_path: nil, back_path: nil, exportable: false)
    @title = title
    @sub_title = sub_title
    @new_path = new_path
    @new_modal_path = new_modal_path
    @embedded = embedded
    @embedded_new_modal_path = embedded_new_modal_path
    @back_path = back_path
    @exportable = exportable
  end

  def outer_padding
    embedded ? "" : "py-6 px-6"
  end

  def inner_padding
    embedded ? "pr-8" : "px-4 sm:px-6 md:px-8"
  end
end
