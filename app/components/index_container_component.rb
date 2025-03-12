# frozen_string_literal: true

class IndexContainerComponent < ApplicationComponent
  attr_reader :title, :sub_title, :new_path, :new_modal_path, :embedded, :embedded_new_modal_path, :back_path, :exportable, :outer_padding_override, :inner_padding_override

  renders_one :search_form
  renders_one :embedded_search_form
  renders_one :actions

  def initialize(title:, new_path: nil, new_modal_path: nil, sub_title: "", embedded: false, embedded_new_modal_path: nil, back_path: nil, exportable: false, outer_padding_override: nil, inner_padding_override: nil)
    @title = title
    @sub_title = sub_title
    @new_path = new_path
    @new_modal_path = new_modal_path
    @embedded = embedded
    @embedded_new_modal_path = embedded_new_modal_path
    @back_path = back_path
    @exportable = exportable
    @outer_padding_override = outer_padding_override
    @inner_padding_override = inner_padding_override
  end

  def outer_padding
    outer_padding_override || (embedded ? "" : "py-4 px-1")
  end

  def inner_padding
    inner_padding_override || (embedded ? "pr-8" : "pt-4 px-2 2xl:px-4")
  end
end
