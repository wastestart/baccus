class Reports::Footer
  attr_accessor :name, :widths, :title, :array

  def initialize(name:, widths:, title:, array:)
    @widths = widths
    @title = title
    @array = array
    @name = name
  end
end
