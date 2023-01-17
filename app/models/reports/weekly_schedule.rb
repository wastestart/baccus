class Reports::WeeklySchedule
  attr_accessor :id, :day_1, :day_2, :day_3, :day_4, :day_5, :day_6, :day_7

  def initialize(id:, day_1: nil, day_2: nil, day_3: nil, day_4: nil, day_5: nil, day_6: nil, day_7: nil)
    @id = id
    @day_1 = day_1
    @day_2 = day_2
    @day_3 = day_3
    @day_4 = day_4
    @day_5 = day_5
    @day_6 = day_6
    @day_7 = day_7
  end
end