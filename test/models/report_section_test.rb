require "test_helper"

class ReportSectionTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end

  def setup
    @schedule_one = Schedule.create(name: "A Test Schedule1", date: Date.today, location: locations(:one), route_type: route_types(:one), waste_type: waste_types(:one), position: 200, active: true)
    @schedule_two = Schedule.create(name: "Test Schedule2", date: Date.today, location: locations(:two), route_type: route_types(:two), waste_type: waste_types(:one), position: 100, active: true)
    @schedule_three = Schedule.create(name: "My Test Schedule3", date: Date.today, location: locations(:two), route_type: route_types(:one), waste_type: waste_types(:one), position: 150, active: true)
  end

  test "should run REPORT_SECTION_DAILY_SCHEDULE with various parameters" do
    assert @schedule_one.persisted?
    assert @schedule_two.persisted?
    assert @schedule_three.persisted?
    report_section = ReportSection.new(id: ReportSection::REPORT_SECTION_DAILY_SCHEDULE)
    results = report_section.run({report_parameters: {start_date: Date.today, end_date: Date.today}})
    assert_equal results.length, 3
    assert_equal results[0].id, @schedule_two.id, "should order by position"
    results = report_section.run({report_parameters: {start_date: Date.today, end_date: Date.today, location_id: locations(:one).id}})
    assert_equal results.length, 1
    assert_equal results[0].id, @schedule_one.id
    results = report_section.run({report_parameters: {start_date: Date.today, end_date: Date.today, route_type_id: route_types(:one).id}})
    assert_equal results.length, 2
    assert_equal results[0].id, @schedule_three.id
    results = report_section.run({report_parameters: {start_date: Date.today, end_date: Date.today, location_id: locations(:two).id, route_type_id: route_types(:one).id}})
    assert_equal results.length, 1
    assert_equal results[0].id, @schedule_three.id
  end

  test "should run REPORT_SECTION_WEEKLY_SCHEDULE with various parameters" do
    report_section = ReportSection.new(id: ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE)
    results = report_section.run({report_parameters: {date: Date.today}})
    assert_equal results.length, 4, "this includes header row"
    results = report_section.run({report_parameters: {date: Date.today, location_id: locations(:one).id}})
    assert_equal results.length, 2, "this includes header row"
    results = report_section.run({report_parameters: {date: Date.today, route_type_id: route_types(:one).id}})
    assert_equal results.length, 3, "this includes header row"
    results = report_section.run({report_parameters: {date: Date.today, location_id: locations(:two).id, route_type_id: route_types(:one).id}})
    assert_equal results.length, 2, "this includes header row"    
  end
end
