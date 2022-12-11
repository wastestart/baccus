# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)
Organisation.create(name: "Your Organisation Name") if Organisation.count.zero?

AdjustmentType.create(description: "Bonus") if AdjustmentType.where(description: "Bonus").count.zero?
AdjustmentType.create(description: "Deduction") if AdjustmentType.where(description: "Deduction").count.zero?

FrequencyType.create(description: "Weekly", weeks: 1) if FrequencyType.where(description: "Weekly").count.zero?
FrequencyType.create(description: "Fortnightly", weeks: 2) if FrequencyType.where(description: "Fortnightly").count.zero?

Organisation.where(build_in_advance_weeks: nil).update_all(build_in_advance_weeks: 26)