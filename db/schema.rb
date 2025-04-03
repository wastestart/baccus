# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.0].define(version: 2025_04_03_151527) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "adjustment_reasons", force: :cascade do |t|
    t.string "description"
    t.bigint "adjustment_type_id", null: false
    t.decimal "amount", precision: 10, scale: 2
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["adjustment_type_id"], name: "index_adjustment_reasons_on_adjustment_type_id"
  end

  create_table "adjustment_types", force: :cascade do |t|
    t.string "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "adjustments", force: :cascade do |t|
    t.bigint "employee_id", null: false
    t.bigint "adjustment_reason_id", null: false
    t.date "date"
    t.decimal "amount", precision: 10, scale: 2
    t.text "details"
    t.string "spoke_to"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "planned_absence_id"
    t.index ["adjustment_reason_id"], name: "index_adjustments_on_adjustment_reason_id"
    t.index ["employee_id"], name: "index_adjustments_on_employee_id"
    t.index ["planned_absence_id"], name: "index_adjustments_on_planned_absence_id"
  end

  create_table "duty_types", force: :cascade do |t|
    t.string "description"
    t.boolean "working", default: false
    t.boolean "authorised", default: false
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "payroll_groups", default: [], array: true
    t.bigint "default_adjustment_reason_id"
    t.boolean "exclude_time_log_exception_report", default: false
    t.boolean "report_missing_adjustment", default: false
    t.boolean "holiday_entitlement", default: false
    t.index ["default_adjustment_reason_id"], name: "index_duty_types_on_default_adjustment_reason_id"
  end

  create_table "employee_entitlement_period_extras", force: :cascade do |t|
    t.bigint "employee_entitlement_period_id", null: false
    t.bigint "extra_holiday_entitlement_reason_id", null: false
    t.decimal "days", precision: 5, scale: 2
    t.string "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["employee_entitlement_period_id"], name: "ix_employee_period_extras_on_employee_entitlement_period"
    t.index ["extra_holiday_entitlement_reason_id"], name: "ix_employee_period_extra_on_extra_holiday_entitlement_reasons"
  end

  create_table "employee_entitlement_periods", force: :cascade do |t|
    t.bigint "employee_id", null: false
    t.bigint "entitlement_period_id", null: false
    t.decimal "contract_holiday_days", precision: 5, scale: 2
    t.decimal "annual_holiday_entitlement", precision: 5, scale: 2
    t.decimal "used_days", precision: 5, scale: 2
    t.decimal "carried_forward", precision: 5, scale: 2
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_employee_entitlement_periods_on_employee_id"
    t.index ["entitlement_period_id"], name: "index_employee_entitlement_periods_on_entitlement_period_id"
  end

  create_table "employee_extra_entitlements", force: :cascade do |t|
    t.bigint "employee_id", null: false
    t.bigint "extra_holiday_entitlement_reason_id", null: false
    t.decimal "days", precision: 5, scale: 2
    t.string "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_employee_extra_entitlements_on_employee_id"
    t.index ["extra_holiday_entitlement_reason_id"], name: "index_employee_extra_on_extra_holiday_entitlement_reasons_id"
  end

  create_table "employee_roles", force: :cascade do |t|
    t.string "description"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "employees", force: :cascade do |t|
    t.string "first_name"
    t.string "last_name"
    t.string "payroll_no"
    t.string "tel_no"
    t.string "mobile_no"
    t.string "email"
    t.bigint "location_id"
    t.bigint "employee_role_id"
    t.boolean "agency", default: false
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "include_saturday_as_workday", default: false
    t.string "work_no"
    t.decimal "default_hours", precision: 5, scale: 2
    t.date "employment_end_date"
    t.decimal "annual_holiday_entitlement", precision: 5, scale: 2
    t.decimal "contract_holiday_days", precision: 5, scale: 2
    t.decimal "monthly_bonus", precision: 10, scale: 2
    t.date "employment_start_date"
    t.boolean "timesheet_required", default: false
    t.integer "restricted_route_types", default: [], array: true
    t.index ["employee_role_id"], name: "index_employees_on_employee_role_id"
    t.index ["location_id"], name: "index_employees_on_location_id"
  end

  create_table "entitlement_periods", force: :cascade do |t|
    t.date "start_date"
    t.date "end_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "extra_holiday_entitlement_reasons", force: :cascade do |t|
    t.string "description"
    t.decimal "default_days", precision: 5, scale: 2
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "flipper_features", force: :cascade do |t|
    t.string "key", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_flipper_features_on_key", unique: true
  end

  create_table "flipper_gates", force: :cascade do |t|
    t.string "feature_key", null: false
    t.string "key", null: false
    t.string "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["feature_key", "key", "value"], name: "index_flipper_gates_on_feature_key_and_key_and_value", unique: true
  end

  create_table "frequency_types", force: :cascade do |t|
    t.string "description"
    t.integer "weeks"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "holiday_request_statuses", force: :cascade do |t|
    t.string "description"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "holiday_requests", force: :cascade do |t|
    t.bigint "employee_id", null: false
    t.bigint "duty_type_id", null: false
    t.bigint "holiday_request_status_id", null: false
    t.date "start_date"
    t.date "end_date"
    t.boolean "start_half_day", default: false
    t.boolean "end_half_day", default: false
    t.string "employee_notes"
    t.string "supervisor_notes"
    t.string "declined_notes"
    t.bigint "planned_absence_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "handled_by_id"
    t.index ["duty_type_id"], name: "index_holiday_requests_on_duty_type_id"
    t.index ["employee_id"], name: "index_holiday_requests_on_employee_id"
    t.index ["handled_by_id"], name: "index_holiday_requests_on_handled_by_id"
    t.index ["holiday_request_status_id"], name: "index_holiday_requests_on_holiday_request_status_id"
    t.index ["planned_absence_id"], name: "index_holiday_requests_on_planned_absence_id"
  end

  create_table "holiday_warn_levels", force: :cascade do |t|
    t.bigint "location_id", null: false
    t.bigint "employee_role_id", null: false
    t.integer "warn_level"
    t.integer "stop_level"
    t.boolean "overridable", default: false
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["employee_role_id"], name: "index_holiday_warn_levels_on_employee_role_id"
    t.index ["location_id"], name: "index_holiday_warn_levels_on_location_id"
  end

  create_table "locations", force: :cascade do |t|
    t.string "name"
    t.string "address"
    t.string "post_code"
    t.string "tel_no"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "default_on_call_notes"
    t.boolean "auto_determine_spare_vehicles", default: false
  end

  create_table "office_rosters", force: :cascade do |t|
    t.string "name"
    t.string "name_color", default: "#ffffff"
    t.string "monday_text"
    t.string "monday_color", default: "#ffffff"
    t.string "tuesday_text"
    t.string "tuesday_color", default: "#ffffff"
    t.string "wednesday_text"
    t.string "wednesday_color", default: "#ffffff"
    t.string "thursday_text"
    t.string "thursday_color", default: "#ffffff"
    t.string "friday_text"
    t.string "friday_color", default: "#ffffff"
    t.string "saturday_text"
    t.string "saturday_color", default: "#ffffff"
    t.string "sunday_text"
    t.string "sunday_color", default: "#ffffff"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "roster_id", null: false
    t.index ["roster_id"], name: "index_office_rosters_on_roster_id"
  end

  create_table "organisations", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "build_in_advance_weeks"
    t.bigint "driver_employee_role_id"
    t.bigint "helper_employee_role_id"
    t.bigint "working_duty_type_id"
    t.integer "default_break_minutes"
    t.bigint "trainee_employee_role_id"
    t.bigint "trainee_duty_type_id"
    t.integer "refresh_interval", default: 2000
    t.string "hidden_schedule_columns", default: [], array: true
    t.index ["driver_employee_role_id"], name: "index_organisations_on_driver_employee_role_id"
    t.index ["helper_employee_role_id"], name: "index_organisations_on_helper_employee_role_id"
    t.index ["trainee_duty_type_id"], name: "index_organisations_on_trainee_duty_type_id"
    t.index ["trainee_employee_role_id"], name: "index_organisations_on_trainee_employee_role_id"
    t.index ["working_duty_type_id"], name: "index_organisations_on_working_duty_type_id"
  end

  create_table "payroll_groups", force: :cascade do |t|
    t.string "description"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "plan_modification_reasons", force: :cascade do |t|
    t.string "description"
    t.boolean "overrideable", default: false
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "plan_occurrence_exceptions", force: :cascade do |t|
    t.bigint "plan_occurrence_id", null: false
    t.bigint "planned_absence_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["plan_occurrence_id"], name: "index_plan_occurrence_exceptions_on_plan_occurrence_id"
    t.index ["planned_absence_id"], name: "index_plan_occurrence_exceptions_on_planned_absence_id"
  end

  create_table "plan_occurrences", force: :cascade do |t|
    t.bigint "vehicle_id"
    t.bigint "driver_id"
    t.bigint "helper_a_id"
    t.bigint "helper_b_id"
    t.bigint "helper_c_id"
    t.boolean "active", default: true
    t.date "date", null: false
    t.bigint "plan_id"
    t.string "notes"
    t.boolean "adhoc", default: false
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "plan_modification_reason_id"
    t.boolean "modified", default: false
    t.integer "plan_occurrence_exceptions_count", default: 0, null: false
    t.bigint "location_id"
    t.integer "position"
    t.integer "helper_number", default: 0
    t.bigint "trainee_id"
    t.boolean "has_helper_numbers", default: false
    t.index ["date"], name: "index_plan_occurrences_on_date"
    t.index ["driver_id"], name: "index_plan_occurrences_on_driver_id"
    t.index ["helper_a_id"], name: "index_plan_occurrences_on_helper_a_id"
    t.index ["helper_b_id"], name: "index_plan_occurrences_on_helper_b_id"
    t.index ["helper_c_id"], name: "index_plan_occurrences_on_helper_c_id"
    t.index ["location_id"], name: "index_plan_occurrences_on_location_id"
    t.index ["plan_id"], name: "index_plan_occurrences_on_plan_id"
    t.index ["plan_modification_reason_id"], name: "index_plan_occurrences_on_plan_modification_reason_id"
    t.index ["trainee_id"], name: "index_plan_occurrences_on_trainee_id"
    t.index ["vehicle_id"], name: "index_plan_occurrences_on_vehicle_id"
  end

  create_table "planned_absences", force: :cascade do |t|
    t.bigint "employee_id", null: false
    t.bigint "duty_type_id", null: false
    t.date "start_date", null: false
    t.date "end_date", null: false
    t.string "notes"
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "start_half_day", default: false
    t.boolean "end_half_day", default: false
    t.index ["duty_type_id"], name: "index_planned_absences_on_duty_type_id"
    t.index ["employee_id"], name: "index_planned_absences_on_employee_id"
    t.index ["end_date"], name: "index_planned_absences_on_end_date"
    t.index ["start_date"], name: "index_planned_absences_on_start_date"
  end

  create_table "plans", force: :cascade do |t|
    t.string "name"
    t.bigint "route_type_id", null: false
    t.bigint "waste_type_id", null: false
    t.bigint "location_id", null: false
    t.bigint "vehicle_id"
    t.bigint "driver_id"
    t.bigint "helper_a_id"
    t.bigint "helper_b_id"
    t.bigint "helper_c_id"
    t.boolean "active", default: true
    t.bigint "frequency_type_id", null: false
    t.date "start_date"
    t.date "end_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "position"
    t.integer "day_of_week"
    t.integer "helper_number", default: 0
    t.string "start_description"
    t.string "tipping_description"
    t.boolean "no_employee_type_restriction", default: false
    t.index ["driver_id"], name: "index_plans_on_driver_id"
    t.index ["frequency_type_id"], name: "index_plans_on_frequency_type_id"
    t.index ["helper_a_id"], name: "index_plans_on_helper_a_id"
    t.index ["helper_b_id"], name: "index_plans_on_helper_b_id"
    t.index ["helper_c_id"], name: "index_plans_on_helper_c_id"
    t.index ["location_id"], name: "index_plans_on_location_id"
    t.index ["route_type_id"], name: "index_plans_on_route_type_id"
    t.index ["vehicle_id"], name: "index_plans_on_vehicle_id"
    t.index ["waste_type_id"], name: "index_plans_on_waste_type_id"
  end

  create_table "public_holidays", force: :cascade do |t|
    t.string "description"
    t.date "date"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "report_parameters", force: :cascade do |t|
    t.bigint "report_id", null: false
    t.string "name"
    t.string "label"
    t.string "field_type"
    t.string "lookup"
    t.string "default"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["report_id"], name: "index_report_parameters_on_report_id"
  end

  create_table "report_sections", force: :cascade do |t|
    t.bigint "report_id", null: false
    t.string "subtitle"
    t.integer "position"
    t.string "fields"
    t.string "headers"
    t.string "group_field"
    t.string "orientation"
    t.boolean "break_on_group", default: true
    t.jsonb "group_footers", default: {}
    t.jsonb "group_headers", default: {}
    t.integer "widths", default: [], array: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "previewable", default: false
    t.index ["report_id"], name: "index_report_sections_on_report_id"
  end

  create_table "reports", force: :cascade do |t|
    t.string "title"
    t.string "description"
    t.boolean "active", default: true
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "page_layout"
    t.string "page_size"
  end

  create_table "rosters", force: :cascade do |t|
    t.string "description"
    t.integer "position"
    t.boolean "show", default: true
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "route_types", force: :cascade do |t|
    t.string "description"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "color"
    t.boolean "domestic", default: false
  end

  create_table "schedule_exceptions", force: :cascade do |t|
    t.bigint "schedule_id", null: false
    t.bigint "planned_absence_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["planned_absence_id"], name: "index_schedule_exceptions_on_planned_absence_id"
    t.index ["schedule_id"], name: "index_schedule_exceptions_on_schedule_id"
  end

  create_table "schedule_maintenances", force: :cascade do |t|
    t.date "date"
    t.bigint "location_id", null: false
    t.integer "off_road_vehicles", default: [], array: true
    t.integer "spare_commercial_vehicles", default: [], array: true
    t.integer "spare_domestic_vehicles", default: [], array: true
    t.integer "spare_drivers", default: [], array: true
    t.integer "spare_helpers", default: [], array: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "on_call_notes"
    t.index ["date", "location_id"], name: "index_schedule_maintenances_on_date_and_location_id", unique: true
    t.index ["location_id"], name: "index_schedule_maintenances_on_location_id"
  end

  create_table "schedule_tabs", force: :cascade do |t|
    t.string "name"
    t.integer "location_ids", default: [], array: true
    t.integer "route_type_ids", default: [], array: true
    t.string "hidden_columns", default: [], array: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "schedules", force: :cascade do |t|
    t.bigint "plan_occurrence_id"
    t.bigint "vehicle_id"
    t.bigint "driver_id"
    t.bigint "helper_a_id"
    t.bigint "helper_b_id"
    t.bigint "helper_c_id"
    t.date "date"
    t.string "notes"
    t.boolean "active", default: true
    t.boolean "adhoc", default: false
    t.string "name"
    t.bigint "plan_modification_reason_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "schedule_weighings_total", precision: 12, scale: 3, default: "0.0", null: false
    t.integer "schedule_weighings_count", default: 0, null: false
    t.bigint "location_id"
    t.integer "position"
    t.integer "helper_number", default: 0
    t.boolean "has_helper_numbers", default: false
    t.integer "schedule_exceptions_count", default: 0, null: false
    t.bigint "trainee_id"
    t.bigint "waste_type_id"
    t.bigint "route_type_id"
    t.jsonb "highlights", default: [], array: true
    t.string "start_description"
    t.string "tipping_description"
    t.boolean "no_employee_type_restriction", default: false
    t.index ["date"], name: "index_schedules_on_date"
    t.index ["driver_id"], name: "index_schedules_on_driver_id"
    t.index ["helper_a_id"], name: "index_schedules_on_helper_a_id"
    t.index ["helper_b_id"], name: "index_schedules_on_helper_b_id"
    t.index ["helper_c_id"], name: "index_schedules_on_helper_c_id"
    t.index ["location_id"], name: "index_schedules_on_location_id"
    t.index ["plan_modification_reason_id"], name: "index_schedules_on_plan_modification_reason_id"
    t.index ["plan_occurrence_id"], name: "index_schedules_on_plan_occurrence_id"
    t.index ["route_type_id"], name: "index_schedules_on_route_type_id"
    t.index ["trainee_id"], name: "index_schedules_on_trainee_id"
    t.index ["vehicle_id"], name: "index_schedules_on_vehicle_id"
    t.index ["waste_type_id"], name: "index_schedules_on_waste_type_id"
  end

  create_table "suppliers", force: :cascade do |t|
    t.string "name"
    t.string "address"
    t.string "post_code"
    t.string "tel_no"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "time_log_entries", force: :cascade do |t|
    t.bigint "time_log_id", null: false
    t.bigint "schedule_id"
    t.bigint "employee_id", null: false
    t.datetime "start_time"
    t.datetime "end_time"
    t.bigint "employee_role_id"
    t.bigint "duty_type_id"
    t.decimal "hours_worked", precision: 5, scale: 2
    t.boolean "complete", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "break_minutes"
    t.index ["duty_type_id"], name: "index_time_log_entries_on_duty_type_id"
    t.index ["employee_id"], name: "index_time_log_entries_on_employee_id"
    t.index ["employee_role_id"], name: "index_time_log_entries_on_employee_role_id"
    t.index ["schedule_id"], name: "index_time_log_entries_on_schedule_id"
    t.index ["time_log_id"], name: "index_time_log_entries_on_time_log_id"
  end

  create_table "time_logs", force: :cascade do |t|
    t.date "date", null: false
    t.string "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "time_log_entries_count", default: 0, null: false
    t.integer "completed_time_log_entries_count", default: 0, null: false
    t.bigint "location_id"
    t.index ["date"], name: "index_time_logs_on_date"
    t.index ["location_id"], name: "index_time_logs_on_location_id"
  end

  create_table "user_schedule_tabs", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "schedule_tab_id", null: false
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["schedule_tab_id"], name: "index_user_schedule_tabs_on_schedule_tab_id"
    t.index ["user_id"], name: "index_user_schedule_tabs_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.boolean "admin", default: false
    t.string "first_name"
    t.string "last_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "invitation_token"
    t.datetime "invitation_created_at"
    t.datetime "invitation_sent_at"
    t.datetime "invitation_accepted_at"
    t.integer "invitation_limit"
    t.string "invited_by_type"
    t.bigint "invited_by_id"
    t.integer "invitations_count", default: 0
    t.boolean "active", default: true
    t.boolean "read_only", default: false
    t.boolean "report_viewer", default: false
    t.boolean "employee_only", default: false
    t.integer "restricted_locations", default: [], array: true
    t.boolean "require_route_type_schedule_create", default: true
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["invitation_token"], name: "index_users_on_invitation_token", unique: true
    t.index ["invited_by_id"], name: "index_users_on_invited_by_id"
    t.index ["invited_by_type", "invited_by_id"], name: "index_users_on_invited_by"
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "vehicles", force: :cascade do |t|
    t.string "registration_no"
    t.string "notes"
    t.bigint "location_id", null: false
    t.boolean "active", default: true
    t.boolean "hired"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "route_type_id"
    t.index ["location_id"], name: "index_vehicles_on_location_id"
    t.index ["route_type_id"], name: "index_vehicles_on_route_type_id"
  end

  create_table "versions", force: :cascade do |t|
    t.string "item_type", null: false
    t.bigint "item_id", null: false
    t.string "event", null: false
    t.string "whodunnit"
    t.jsonb "object"
    t.datetime "created_at"
    t.jsonb "object_changes"
    t.index ["item_type", "item_id"], name: "index_versions_on_item_type_and_item_id"
  end

  create_table "waste_types", force: :cascade do |t|
    t.string "description"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "adjustment_reasons", "adjustment_types"
  add_foreign_key "adjustments", "adjustment_reasons"
  add_foreign_key "adjustments", "employees"
  add_foreign_key "adjustments", "planned_absences"
  add_foreign_key "duty_types", "adjustment_reasons", column: "default_adjustment_reason_id"
  add_foreign_key "employee_entitlement_period_extras", "employee_entitlement_periods"
  add_foreign_key "employee_entitlement_period_extras", "extra_holiday_entitlement_reasons"
  add_foreign_key "employee_entitlement_periods", "employees"
  add_foreign_key "employee_entitlement_periods", "entitlement_periods"
  add_foreign_key "employee_extra_entitlements", "employees"
  add_foreign_key "employee_extra_entitlements", "extra_holiday_entitlement_reasons"
  add_foreign_key "employees", "employee_roles"
  add_foreign_key "employees", "locations"
  add_foreign_key "holiday_requests", "duty_types"
  add_foreign_key "holiday_requests", "employees"
  add_foreign_key "holiday_requests", "holiday_request_statuses"
  add_foreign_key "holiday_requests", "planned_absences"
  add_foreign_key "holiday_requests", "users", column: "handled_by_id"
  add_foreign_key "holiday_warn_levels", "employee_roles"
  add_foreign_key "holiday_warn_levels", "locations"
  add_foreign_key "office_rosters", "rosters"
  add_foreign_key "organisations", "duty_types", column: "trainee_duty_type_id"
  add_foreign_key "organisations", "duty_types", column: "working_duty_type_id"
  add_foreign_key "organisations", "employee_roles", column: "driver_employee_role_id"
  add_foreign_key "organisations", "employee_roles", column: "helper_employee_role_id"
  add_foreign_key "organisations", "employee_roles", column: "trainee_employee_role_id"
  add_foreign_key "plan_occurrence_exceptions", "plan_occurrences"
  add_foreign_key "plan_occurrence_exceptions", "planned_absences"
  add_foreign_key "plan_occurrences", "employees", column: "driver_id"
  add_foreign_key "plan_occurrences", "employees", column: "helper_a_id"
  add_foreign_key "plan_occurrences", "employees", column: "helper_b_id"
  add_foreign_key "plan_occurrences", "employees", column: "helper_c_id"
  add_foreign_key "plan_occurrences", "employees", column: "trainee_id"
  add_foreign_key "plan_occurrences", "locations"
  add_foreign_key "plan_occurrences", "plan_modification_reasons"
  add_foreign_key "plan_occurrences", "plans"
  add_foreign_key "plan_occurrences", "vehicles"
  add_foreign_key "planned_absences", "duty_types"
  add_foreign_key "planned_absences", "employees"
  add_foreign_key "plans", "employees", column: "driver_id"
  add_foreign_key "plans", "employees", column: "helper_a_id"
  add_foreign_key "plans", "employees", column: "helper_b_id"
  add_foreign_key "plans", "employees", column: "helper_c_id"
  add_foreign_key "plans", "frequency_types"
  add_foreign_key "plans", "locations"
  add_foreign_key "plans", "route_types"
  add_foreign_key "plans", "vehicles"
  add_foreign_key "plans", "waste_types"
  add_foreign_key "report_parameters", "reports"
  add_foreign_key "report_sections", "reports"
  add_foreign_key "schedule_exceptions", "planned_absences"
  add_foreign_key "schedule_exceptions", "schedules"
  add_foreign_key "schedule_maintenances", "locations"
  add_foreign_key "schedules", "employees", column: "driver_id"
  add_foreign_key "schedules", "employees", column: "helper_a_id"
  add_foreign_key "schedules", "employees", column: "helper_b_id"
  add_foreign_key "schedules", "employees", column: "helper_c_id"
  add_foreign_key "schedules", "employees", column: "trainee_id"
  add_foreign_key "schedules", "locations"
  add_foreign_key "schedules", "plan_modification_reasons"
  add_foreign_key "schedules", "plan_occurrences"
  add_foreign_key "schedules", "route_types"
  add_foreign_key "schedules", "vehicles"
  add_foreign_key "schedules", "waste_types"
  add_foreign_key "time_log_entries", "duty_types"
  add_foreign_key "time_log_entries", "employee_roles"
  add_foreign_key "time_log_entries", "employees"
  add_foreign_key "time_log_entries", "schedules"
  add_foreign_key "time_log_entries", "time_logs"
  add_foreign_key "time_logs", "locations"
  add_foreign_key "user_schedule_tabs", "schedule_tabs"
  add_foreign_key "user_schedule_tabs", "users"
  add_foreign_key "vehicles", "locations"
  add_foreign_key "vehicles", "route_types"

  create_view "audit_versions", sql_definition: <<-SQL
      SELECT versions.id,
      versions.item_type,
      versions.item_id,
      versions.event,
      versions.object,
      versions.created_at,
      versions.object_changes,
      users.id AS user_id,
      users.first_name,
      users.last_name,
      users.email
     FROM (versions
       LEFT JOIN users ON (((versions.whodunnit)::integer = users.id)));
  SQL
  create_view "employee_plans_summaries", sql_definition: <<-SQL
      SELECT plans.driver_id AS employee_id,
      plans.id AS plan_id,
      plans.name AS plan_name,
      locations.name AS location_name,
      plans.start_date,
      EXTRACT(isodow FROM plans.start_date) AS day_of_week,
      frequency_types.description AS frequency,
      'Driver'::text AS role_type
     FROM ((plans
       JOIN frequency_types ON ((plans.frequency_type_id = frequency_types.id)))
       JOIN locations ON ((plans.location_id = locations.id)))
    WHERE ((plans.active = true) AND (plans.driver_id IS NOT NULL))
  UNION
   SELECT plans.helper_a_id AS employee_id,
      plans.id AS plan_id,
      plans.name AS plan_name,
      locations.name AS location_name,
      plans.start_date,
      EXTRACT(isodow FROM plans.start_date) AS day_of_week,
      frequency_types.description AS frequency,
      'Helper'::text AS role_type
     FROM ((plans
       JOIN frequency_types ON ((plans.frequency_type_id = frequency_types.id)))
       JOIN locations ON ((plans.location_id = locations.id)))
    WHERE ((plans.active = true) AND (plans.helper_a_id IS NOT NULL))
  UNION
   SELECT plans.helper_b_id AS employee_id,
      plans.id AS plan_id,
      plans.name AS plan_name,
      locations.name AS location_name,
      plans.start_date,
      EXTRACT(isodow FROM plans.start_date) AS day_of_week,
      frequency_types.description AS frequency,
      'Helper'::text AS role_type
     FROM ((plans
       JOIN frequency_types ON ((plans.frequency_type_id = frequency_types.id)))
       JOIN locations ON ((plans.location_id = locations.id)))
    WHERE ((plans.active = true) AND (plans.helper_b_id IS NOT NULL))
  UNION
   SELECT plans.helper_c_id AS employee_id,
      plans.id AS plan_id,
      plans.name AS plan_name,
      locations.name AS location_name,
      plans.start_date,
      EXTRACT(isodow FROM plans.start_date) AS day_of_week,
      frequency_types.description AS frequency,
      'Helper'::text AS role_type
     FROM ((plans
       JOIN frequency_types ON ((plans.frequency_type_id = frequency_types.id)))
       JOIN locations ON ((plans.location_id = locations.id)))
    WHERE ((plans.active = true) AND (plans.helper_c_id IS NOT NULL));
  SQL
  create_view "schedule_time_logs_summaries", sql_definition: <<-SQL
      SELECT schedules.id,
      schedules.date,
      date_part('week'::text, schedules.date) AS week_no,
      schedules.name,
      locations.name AS location,
      drivers.first_name AS driver_first_name,
      drivers.last_name AS driver_last_name,
      route_types.description AS route_type,
      waste_types.description AS waste_type,
      vehicles.registration_no AS vehicle_registration,
      count(time_log_entries.id) AS time_log_entry_records,
      sum(COALESCE(time_log_entries.hours_worked, (0)::numeric)) AS total_hours,
      sum(
          CASE
              WHEN (time_log_entries.employee_role_id = organisations.driver_employee_role_id) THEN COALESCE(time_log_entries.hours_worked, (0)::numeric)
              ELSE (0)::numeric
          END) AS driver_hours,
      sum(
          CASE
              WHEN (time_log_entries.employee_role_id = organisations.helper_employee_role_id) THEN COALESCE(time_log_entries.hours_worked, (0)::numeric)
              ELSE (0)::numeric
          END) AS helper_hours,
      sum(
          CASE
              WHEN (time_log_entries.employee_role_id = organisations.trainee_employee_role_id) THEN COALESCE(time_log_entries.hours_worked, (0)::numeric)
              ELSE (0)::numeric
          END) AS trainee_hours,
      sum(
          CASE
              WHEN (employees.agency = true) THEN COALESCE(time_log_entries.hours_worked, (0)::numeric)
              ELSE (0)::numeric
          END) AS agency_hours,
      count(time_log_entries.id) AS time_log_entries_count,
      sum(
          CASE
              WHEN (time_log_entries.complete = true) THEN 1
              ELSE 0
          END) AS completed_time_log_entries,
          CASE
              WHEN (count(time_log_entries.id) = sum(
              CASE
                  WHEN (time_log_entries.complete = true) THEN 1
                  ELSE 0
              END)) THEN 1
              ELSE 0
          END AS completed_schedule,
      schedules.location_id,
      schedules.route_type_id,
      schedules.waste_type_id,
      schedules.driver_id,
      schedules.vehicle_id
     FROM ((((((((schedules
       JOIN locations ON ((schedules.location_id = locations.id)))
       JOIN route_types ON ((schedules.route_type_id = route_types.id)))
       JOIN waste_types ON ((schedules.waste_type_id = waste_types.id)))
       LEFT JOIN time_log_entries ON ((schedules.id = time_log_entries.schedule_id)))
       LEFT JOIN employees ON ((time_log_entries.employee_id = employees.id)))
       LEFT JOIN employees drivers ON ((schedules.driver_id = drivers.id)))
       LEFT JOIN vehicles ON ((schedules.vehicle_id = vehicles.id)))
       CROSS JOIN organisations)
    WHERE (schedules.active = true)
    GROUP BY schedules.date, schedules.id, schedules.name, locations.name, route_types.description, waste_types.description, schedules.location_id, schedules.route_type_id, schedules.waste_type_id, schedules.driver_id, schedules.vehicle_id, vehicles.registration_no, drivers.first_name, drivers.last_name
    ORDER BY schedules.date;
  SQL
  create_view "scheduled_employees", sql_definition: <<-SQL
      SELECT schedules.id,
      schedules.date,
      schedules.driver_id AS employee_id,
      'driver'::text AS scheduled_type
     FROM schedules
    WHERE ((schedules.active = true) AND (schedules.driver_id IS NOT NULL))
  UNION ALL
   SELECT schedules.id,
      schedules.date,
      schedules.helper_a_id AS employee_id,
      'helper_a'::text AS scheduled_type
     FROM schedules
    WHERE ((schedules.active = true) AND (schedules.helper_a_id IS NOT NULL))
  UNION ALL
   SELECT schedules.id,
      schedules.date,
      schedules.helper_b_id AS employee_id,
      'helper_b'::text AS scheduled_type
     FROM schedules
    WHERE ((schedules.active = true) AND (schedules.helper_b_id IS NOT NULL))
  UNION ALL
   SELECT schedules.id,
      schedules.date,
      schedules.helper_c_id AS employee_id,
      'helper_c'::text AS scheduled_type
     FROM schedules
    WHERE ((schedules.active = true) AND (schedules.helper_c_id IS NOT NULL));
  SQL
  create_view "time_log_absence_no_planned_absences", sql_definition: <<-SQL
      SELECT time_logs.date,
      duty_types.description AS duty_type,
      employees.first_name,
      employees.last_name,
      time_log_entries.hours_worked,
      locations.name AS location,
          CASE
              WHEN (other_absences.id IS NULL) THEN 'N'::text
              ELSE 'Y'::text
          END AS other_absence_recorded,
      other_duty_types.description AS other_absence_type,
      locations.id AS location_id,
      time_log_entries.employee_id,
      time_log_entries.duty_type_id,
          CASE
              WHEN (time_log_entries.hours_worked IS NOT NULL) THEN 'Hours recorded: if working change duty type to working on time log.'::text
              WHEN (other_absences.id IS NOT NULL) THEN 'Other absence recorded: no action required if other absence type is accurate.'::text
              ELSE 'No absence recorded: please confirm employee was absent and record absence record for this date.'::text
          END AS notes
     FROM (((((((time_log_entries
       JOIN time_logs ON ((time_log_entries.time_log_id = time_logs.id)))
       JOIN duty_types ON ((time_log_entries.duty_type_id = duty_types.id)))
       JOIN employees ON ((time_log_entries.employee_id = employees.id)))
       JOIN locations ON ((employees.location_id = locations.id)))
       LEFT JOIN planned_absences ON (((time_log_entries.employee_id = planned_absences.employee_id) AND (time_log_entries.duty_type_id = planned_absences.duty_type_id) AND (planned_absences.start_date <= time_logs.date) AND (planned_absences.end_date >= time_logs.date) AND (planned_absences.active = true))))
       LEFT JOIN planned_absences other_absences ON (((time_log_entries.employee_id = other_absences.employee_id) AND (other_absences.start_date <= time_logs.date) AND (other_absences.end_date >= time_logs.date) AND (other_absences.active = true))))
       LEFT JOIN duty_types other_duty_types ON ((other_absences.duty_type_id = other_duty_types.id)))
    WHERE ((time_log_entries.duty_type_id IN ( SELECT duty_types_1.id
             FROM duty_types duty_types_1
            WHERE ((duty_types_1.working = false) AND (duty_types_1.exclude_time_log_exception_report = false)))) AND (planned_absences.id IS NULL))
    ORDER BY employees.last_name, time_logs.date;
  SQL
  create_view "absence_adjustments", sql_definition: <<-SQL
      SELECT gs.absence_date,
      planned_absences.employee_id,
      duty_types.description AS duty_type,
      employees.first_name,
      employees.last_name,
      employees.payroll_no,
      locations.name AS location,
      planned_absences.notes,
      employees.location_id,
      adjustment_reasons.description AS adjustment_reason,
      adjustments.details,
      adjustments.spoke_to,
      adjustments.amount,
      adjustments.id AS adjustment_id
     FROM ((((((planned_absences
       JOIN employees ON ((planned_absences.employee_id = employees.id)))
       JOIN duty_types ON ((planned_absences.duty_type_id = duty_types.id)))
       JOIN locations ON ((employees.location_id = locations.id)))
       CROSS JOIN LATERAL generate_series((planned_absences.start_date)::timestamp with time zone, (planned_absences.end_date)::timestamp with time zone, 'P1D'::interval) gs(absence_date))
       LEFT JOIN adjustments ON (((employees.id = adjustments.employee_id) AND (adjustments.date = gs.absence_date))))
       LEFT JOIN adjustment_reasons ON ((adjustments.adjustment_reason_id = adjustment_reasons.id)))
    WHERE ((EXTRACT(isodow FROM gs.absence_date) <> (7)::numeric) AND ((EXTRACT(isodow FROM gs.absence_date) <> (6)::numeric) OR (employees.include_saturday_as_workday = true)) AND (planned_absences.active = true) AND (duty_types.report_missing_adjustment = true));
  SQL
  create_view "employee_time_log_day_summaries", sql_definition: <<-SQL
      SELECT time_logs.date,
      time_log_entries.employee_id,
          CASE
              WHEN (EXTRACT(isodow FROM time_logs.date) < (6)::numeric) THEN 1
              ELSE 0
          END AS workday,
          CASE
              WHEN ((EXTRACT(isodow FROM time_logs.date) = (6)::numeric) AND (public_holiday_dates.date IS NULL)) THEN 1
              ELSE 0
          END AS saturday,
          CASE
              WHEN ((EXTRACT(isodow FROM time_logs.date) = (7)::numeric) AND (public_holiday_dates.date IS NULL)) THEN 1
              ELSE 0
          END AS sunday,
          CASE
              WHEN (public_holiday_dates.date IS NOT NULL) THEN 1
              ELSE 0
          END AS public_holiday
     FROM (((time_logs
       JOIN time_log_entries ON ((time_logs.id = time_log_entries.time_log_id)))
       JOIN employees ON ((time_log_entries.employee_id = employees.id)))
       LEFT JOIN ( SELECT DISTINCT public_holidays.date
             FROM public_holidays
            WHERE (public_holidays.active = true)) public_holiday_dates ON ((time_logs.date = public_holiday_dates.date)))
    WHERE ((time_log_entries.hours_worked > (0)::numeric) AND ((employees.employment_end_date IS NULL) OR (employees.employment_end_date >= time_logs.date)))
    GROUP BY time_logs.date, time_log_entries.employee_id, public_holiday_dates.date;
  SQL
  create_view "employee_time_logs_summaries", sql_definition: <<-SQL
      SELECT employees.id,
      EXTRACT(month FROM time_logs.date) AS time_month,
      EXTRACT(year FROM time_logs.date) AS time_year,
      sum(time_log_entries.hours_worked) AS total_hours,
      sum(
          CASE
              WHEN (EXTRACT(isodow FROM time_logs.date) < (6)::numeric) THEN time_log_entries.hours_worked
              ELSE (0)::numeric
          END) AS total_weekday_hours,
      sum(
          CASE
              WHEN ((EXTRACT(isodow FROM time_logs.date) = (6)::numeric) AND (public_holiday_dates.date IS NULL)) THEN time_log_entries.hours_worked
              ELSE (0)::numeric
          END) AS total_saturday_hours,
      sum(
          CASE
              WHEN ((EXTRACT(isodow FROM time_logs.date) = (7)::numeric) AND (public_holiday_dates.date IS NULL)) THEN time_log_entries.hours_worked
              ELSE (0)::numeric
          END) AS total_sunday_hours,
      sum(
          CASE
              WHEN (public_holiday_dates.date IS NOT NULL) THEN time_log_entries.hours_worked
              ELSE (0)::numeric
          END) AS total_public_holiday_hours,
      sum(
          CASE
              WHEN ((duty_types.id IS NOT NULL) AND (10 = ANY (duty_types.payroll_groups))) THEN time_log_entries.hours_worked
              ELSE (0)::numeric
          END) AS total_rate_1_5_hours,
      sum(
          CASE
              WHEN ((duty_types.id IS NOT NULL) AND (11 = ANY (duty_types.payroll_groups))) THEN time_log_entries.hours_worked
              ELSE (0)::numeric
          END) AS total_rate_2_hours
     FROM ((((employees
       JOIN time_log_entries ON ((employees.id = time_log_entries.employee_id)))
       JOIN time_logs ON ((time_log_entries.time_log_id = time_logs.id)))
       LEFT JOIN duty_types ON ((time_log_entries.duty_type_id = duty_types.id)))
       LEFT JOIN ( SELECT DISTINCT public_holidays.date
             FROM public_holidays
            WHERE (public_holidays.active = true)) public_holiday_dates ON ((time_logs.date = public_holiday_dates.date)))
    WHERE ((employees.employment_end_date IS NULL) OR (employees.employment_end_date >= time_logs.date))
    GROUP BY employees.id, (EXTRACT(month FROM time_logs.date)), (EXTRACT(year FROM time_logs.date));
  SQL
  create_view "payroll_planned_absences", sql_definition: <<-SQL
      SELECT planned_absences.id,
      planned_absences.employee_id,
      planned_absences.duty_type_id,
      planned_absences.start_date,
      planned_absences.end_date,
      planned_absences.notes,
      planned_absences.active,
      COALESCE((1 = ANY (duty_types.payroll_groups)), false) AS absent_payroll_group,
      COALESCE((2 = ANY (duty_types.payroll_groups)), false) AS holiday_payroll_group,
      COALESCE((3 = ANY (duty_types.payroll_groups)), false) AS paid_leave_payroll_group,
      COALESCE((4 = ANY (duty_types.payroll_groups)), false) AS parental_leave_payroll_group,
      COALESCE((5 = ANY (duty_types.payroll_groups)), false) AS sick_certified_payroll_group,
      COALESCE((6 = ANY (duty_types.payroll_groups)), false) AS sick_uncertified_payroll_group,
      COALESCE((7 = ANY (duty_types.payroll_groups)), false) AS sick_work_payroll_group,
      COALESCE((8 = ANY (duty_types.payroll_groups)), false) AS unpaid_leave_payroll_group,
      COALESCE((9 = ANY (duty_types.payroll_groups)), false) AS not_scheduled_payroll_group
     FROM ((planned_absences
       JOIN duty_types ON ((planned_absences.duty_type_id = duty_types.id)))
       JOIN employees ON ((planned_absences.employee_id = employees.id)))
    WHERE ((employees.employment_end_date IS NULL) OR (employees.employment_end_date >= planned_absences.start_date));
  SQL
  create_view "employee_adjustments_summaries", sql_definition: <<-SQL
      SELECT employees.id,
      EXTRACT(month FROM adjustments.date) AS adjustment_month,
      EXTRACT(year FROM adjustments.date) AS adjustment_year,
      count(adjustments.id) AS number_of_adjustments,
      sum(adjustments.amount) AS total_adjustments
     FROM (employees
       JOIN adjustments ON ((employees.id = adjustments.employee_id)))
    WHERE ((adjustments.amount <> (0)::numeric) AND ((employees.employment_end_date IS NULL) OR (employees.employment_end_date >= adjustments.date)))
    GROUP BY employees.id, (EXTRACT(month FROM adjustments.date)), (EXTRACT(year FROM adjustments.date));
  SQL
  create_view "agency_emplyoee_hours", sql_definition: <<-SQL
      SELECT time_logs.date,
      time_log_entries.employee_id,
      min(time_log_entries.start_time) AS start_time,
      max(time_log_entries.end_time) AS end_time,
      sum(time_log_entries.hours_worked) AS hours_worked,
          CASE
              WHEN (sum(time_log_entries.hours_worked) < employees.default_hours) THEN employees.default_hours
              ELSE NULL::numeric
          END AS agreed_min_hours,
      employees.first_name,
      employees.last_name,
      employees.location_id,
      employee_roles.description AS role
     FROM (((time_logs
       JOIN time_log_entries ON ((time_logs.id = time_log_entries.time_log_id)))
       JOIN employees ON ((time_log_entries.employee_id = employees.id)))
       LEFT JOIN employee_roles ON ((time_log_entries.employee_role_id = employee_roles.id)))
    WHERE ((employees.agency = true) AND (time_log_entries.hours_worked IS NOT NULL))
    GROUP BY time_logs.date, time_log_entries.employee_id, employees.default_hours, employees.first_name, employees.last_name, employees.location_id, employee_roles.description;
  SQL
  create_view "overlapping_time_log_entries", sql_definition: <<-SQL
      SELECT time_logs.date,
      employees.first_name,
      employees.last_name,
      locations.name AS location,
      schedules.name AS schedule,
      duty_types.description AS duty_type,
      (time_log_entries_outer.start_time)::time without time zone AS start_time,
      (time_log_entries_outer.end_time)::time without time zone AS end_time,
      locations.id AS location_id,
      employees.id AS employee_id
     FROM (((((time_log_entries time_log_entries_outer
       JOIN time_logs ON ((time_log_entries_outer.time_log_id = time_logs.id)))
       JOIN employees ON ((time_log_entries_outer.employee_id = employees.id)))
       LEFT JOIN schedules ON ((time_log_entries_outer.schedule_id = schedules.id)))
       JOIN locations ON ((employees.location_id = locations.id)))
       LEFT JOIN duty_types ON ((time_log_entries_outer.duty_type_id = duty_types.id)))
    WHERE ((EXISTS ( SELECT 1
             FROM time_log_entries time_log_entries_inner
            WHERE ((numrange(EXTRACT(epoch FROM
                  CASE
                      WHEN ((time_log_entries_outer.start_time)::time without time zone > (time_log_entries_outer.end_time)::time without time zone) THEN ((time_logs.date - 'P1D'::interval) + ((time_log_entries_outer.start_time)::time without time zone)::interval)
                      ELSE (time_logs.date + (time_log_entries_outer.start_time)::time without time zone)
                  END), (EXTRACT(epoch FROM (time_logs.date + (time_log_entries_outer.end_time)::time without time zone)) - (1)::numeric), '[]'::text) && numrange(EXTRACT(epoch FROM
                  CASE
                      WHEN ((time_log_entries_inner.start_time)::time without time zone > (time_log_entries_inner.end_time)::time without time zone) THEN ((time_logs.date - 'P1D'::interval) + ((time_log_entries_inner.start_time)::time without time zone)::interval)
                      ELSE (time_logs.date + (time_log_entries_inner.start_time)::time without time zone)
                  END), (EXTRACT(epoch FROM (time_logs.date + (time_log_entries_inner.end_time)::time without time zone)) - (1)::numeric), '[]'::text)) AND (time_log_entries_inner.employee_id = time_log_entries_outer.employee_id) AND (time_log_entries_inner.time_log_id = time_log_entries_outer.time_log_id) AND (time_log_entries_inner.id <> time_log_entries_outer.id) AND (time_log_entries_inner.start_time IS NOT NULL) AND (time_log_entries_inner.end_time IS NOT NULL) AND (EXTRACT(epoch FROM (time_log_entries_inner.start_time)::time without time zone) <> EXTRACT(epoch FROM (time_log_entries_inner.end_time)::time without time zone))))) AND (time_log_entries_outer.start_time IS NOT NULL) AND (time_log_entries_outer.end_time IS NOT NULL) AND (EXTRACT(epoch FROM (time_log_entries_outer.start_time)::time without time zone) <> EXTRACT(epoch FROM (time_log_entries_outer.end_time)::time without time zone)))
    ORDER BY time_log_entries_outer.time_log_id, time_log_entries_outer.employee_id, time_log_entries_outer.start_time;
  SQL
  create_view "planned_absences_logs", sql_definition: <<-SQL
      SELECT planned_absences.id,
      planned_absences.employee_id,
      planned_absences.duty_type_id,
      planned_absences.start_date,
      planned_absences.end_date,
      planned_absences.notes,
      planned_absences.active,
      planned_absences.created_at,
      planned_absences.updated_at,
      planned_absences.start_half_day,
      planned_absences.end_half_day,
      gs.absence_date,
      employees.location_id,
      employees.first_name,
      employees.last_name,
      employees.agency,
      locations.name AS location_name,
      employee_roles.description AS employee_role,
      employees.payroll_no,
      employees.include_saturday_as_workday,
      duty_types.description AS duty_type,
      employees.employment_end_date,
      employees.timesheet_required
     FROM (((((planned_absences
       JOIN employees ON ((planned_absences.employee_id = employees.id)))
       JOIN employee_roles ON ((employees.employee_role_id = employee_roles.id)))
       JOIN duty_types ON ((planned_absences.duty_type_id = duty_types.id)))
       JOIN locations ON ((employees.location_id = locations.id)))
       CROSS JOIN LATERAL generate_series((planned_absences.start_date)::timestamp with time zone, (planned_absences.end_date)::timestamp with time zone, 'P1D'::interval) gs(absence_date))
    WHERE (planned_absences.active = true);
  SQL
end
