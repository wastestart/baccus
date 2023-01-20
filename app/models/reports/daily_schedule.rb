class Reports::DailySchedule
  attr_accessor :id, :schedule_date, :name, :waste_type, :vehicle, :driver, :helper_a, :helper_b, :helper_c

  def initialize(id:, schedule_date:, name: nil, waste_type: nil, vehicle: nil, driver: nil, helper_a: nil, helper_b: nil, helper_c: nil)
    @id = id
    @schedule_date = schedule_date
    @name = name
    @waste_type = waste_type
    @vehicle = vehicle
    @driver = driver
    @helper_a = helper_a
    @helper_b = helper_b
    @helper_c = helper_c
  end
end