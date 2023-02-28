class Reports::Absence
  attr_accessor :id, :name, :location, :absence_type, :start_date, :end_date

  def initialize(id:, name:, location:, absence_type:, start_date:, end_date:)
    @id = id
    @name = name
    @location = location
    @absence_type = absence_type
    @start_date = start_date
    @end_date = end_date
  end
end