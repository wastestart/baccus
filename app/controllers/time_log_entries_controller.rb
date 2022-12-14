class TimeLogEntriesController < ApplicationController
  before_action :authenticate_user!

  # GET /time_log_entries or /time_log_entries.json
  def index
    @time_log_entries = TimeLogEntry.all
  end
end
