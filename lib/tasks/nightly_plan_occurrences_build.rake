
# Job Designed to Run Nightly Check all plans to see if new occurrences required.
# Just run through one by one and update the plan occurrences.
# Not adding any to the queue as this is a one off job.


# on zsh shell need to escape the [ ] with \[ \]

desc "Get active plans run plan occurrence update on them."
task :nightly_plan_occurrences_build => :environment do |_t, args|
  plans = Plan.where(active: true)
  plans.each do |plan|
    plan.update_plan_occurrences
  end
end