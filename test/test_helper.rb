require "simplecov"
SimpleCov.start "rails" do
  add_filter "/bin/"
  add_filter do |source_file|
    source_file.lines.count < 5
  end
end

ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

Dir[Rails.root.join("test", "support", "**", "*.rb")].each { |f| require f }

class ActiveSupport::TestCase
  # Run tests in parallel with specified workers
  parallelize(workers: 1)

  # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
  fixtures :all

  # Add more helper methods to be used by all tests here...
end

class ActiveSupport::TestCase
  include Devise::Test::IntegrationHelpers
  include ScheduleHelpers
  include HolidayHelpers
  include PlanOccurrenceHelpers
end
