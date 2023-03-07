# Job Designed to Run periodically to fix time log counts.
# Not sure what is causing the counts to be wrong but this will fix them.


# on zsh shell need to escape the [ ] with \[ \]

desc "Fix the time log counts."
task :fix_time_log_counts => :environment do |_t, args|
  TimeLog.all.each do |t|
    TimeLogEntry.where(time_log_id: t.id).counter_culture_fix_counts
  end
end
   