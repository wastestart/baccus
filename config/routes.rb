require "sidekiq/web"

Rails.application.routes.draw do
  authenticate :user, lambda { |u| u.admin? } do
    mount Flipper::UI.app(Flipper) => "/flipper"
    mount Sidekiq::Web => "/sidekiq"
    mount PgHero::Engine, at: "pghero"
  end

  devise_for :users, controllers: {sessions: "users/sessions", registrations: "users/registrations"}

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  root "home#index"
  get "about/index"

  resources :dashboards, only: [:index]
  resources :users, only: [:index, :update] do
    post :toggles, to: "users/toggles#update"
    resource :restricted_locations, only: [:edit, :update], controller: "users/restricted_locations"
    resource :invitation_changes, only: [:update, :destroy], controller: "users/invitation_changes"
  end

  # Only allow one organisation to be created
  resources :organisations, only: [:edit, :update]

  # Settings
  resources :adjustment_reasons, except: [:destroy]
  resources :duty_types, except: [:destroy]
  resources :holiday_warn_levels, except: [:show, :destroy]
  resources :plan_modification_reasons, except: [:show, :destroy]
  resources :public_holidays, except: [:show, :destroy]
  resources :locations, except: [:show, :destroy]
  resources :suppliers, except: [:show, :destroy]
  resources :vehicles, except: [:show, :destroy]
  resources :extra_holiday_entitlement_reasons, except: [:show, :destroy]
  resources :entitlement_periods, except: [:show, :destroy]
  resources :build_entitlement_period_employees, only: [:edit, :update]
  resources :build_entitlement_period_carry_over_employees, only: [:edit, :update]

  # Types
  resources :route_types, except: [:show, :destroy, :new]
  resources :employee_roles, except: [:show, :destroy, :new]
  resources :waste_types, except: [:show, :destroy, :new]

  # Employees
  resources :employees, except: [:destroy] do
    resources :tabs, only: [:index], controller: "employees/tabs"
    resources :details, only: [:index], controller: "employees/details"
    resources :time_log_entries, only: [:index, :edit, :update]
    resources :entitlements, only: [:index], controller: "employees/entitlements"
    resources :holidays, only: [:new, :edit, :create, :update], controller: "employees/holidays"
    resources :holiday_requests, only: [:index, :new, :edit, :create, :update], controller: "employees/holiday_requests"
    resources :planned_absences, only: [:index, :edit, :update, :new, :create]
    resources :adjustments, only: [:index, :edit, :update, :new, :create, :destroy]
    resources :employee_entitlement_periods, only: [:index, :edit, :create, :update], controller: "employee_entitlement_periods"
  end
  get "employee_entitlements/:employee_id", to: "employees/entitlements#edit", as: "edit_employee_entitlement"
  patch "employee_entitlements/:employee_id", to: "employees/entitlements#update", as: "employee_entitlement"

  resources :holiday_conflicts, only: [:index]

  resources :holiday_requests, except: [:destoy, :show]

  namespace :holiday_requests do
    resources :approves, only: [:edit, :update]
    resources :declines, only: [:edit, :update]
  end

  resources :planned_absences, except: [:destroy, :show] do
    resources :planned_absence_exceptions, only: [:index]
  end
  resources :planned_absences_days, only: [:index], controller: "planned_absences/days"
  resources :entitlement_period_employees, only: [:index]

  resources :calendar_planned_absences, only: [:index], controller: "planned_absences/calendar" do
    resources :planned_absences, only: [:edit, :update, :new, :create]
  end

  resources :adjustments, except: [:show]
  resources :adjustments_days, only: [:index], controller: "adjustments/days"

  resources :dates, except: [:index, :show, :edit, :new, :update, :create, :destroy] do
    resources :planned_absences, only: [:edit, :update, :new, :create]
    resources :adjustments, only: [:edit, :update, :new, :create]
  end

  # Plans and Schedules
  resources :plans, except: [:destroy]
  resources :plan_occurrences, except: [:destroy] do
    resources :plan_occurrence_exceptions, only: [:index]
  end
  namespace :plan_occurrences do
    resources :schedules, only: [:new, :create]
  end
  resources :schedules, except: [:destroy] do
    resource :driver, only: [:edit, :update, :show], controller: "schedules/driver"
    resource :vehicle, only: [:edit, :update, :show], controller: "schedules/vehicle"
    resource :helper_a, only: [:edit, :update, :show], controller: "schedules/helper_a"
    resource :helper_b, only: [:edit, :update, :show], controller: "schedules/helper_b"
    resource :helper_c, only: [:edit, :update, :show], controller: "schedules/helper_c"
    resources :time_logs, only: [:edit] do
      resources :time_log_entries, only: [:new, :create]
    end
    resources :employee_allocations, only: [:index], controller: "schedules/employee_allocations"
    resources :vehicle_allocations, only: [:index], controller: "schedules/vehicle_allocations"
    resources :highlights, only: [:update], controller: "schedules/highlights"
  end
  resources :unallocated_employees, only: [:index]

  resources :read_only_schedules, only: [:index] do
    resources :employees, only: [:show], controller: "read_only_schedules/employees"
  end
  resource :batch_schedule, only: [:edit, :new, :create]
  resources :schedule_maintenances, only: [:new, :edit, :update]
  resources :time_logs, only: [:index, :show, :edit, :update] do
    resources :time_log_entries, only: [:new, :create]
  end
  resources :time_log_entries, only: [:index]

  namespace :schedules do
    get "weekly/index"
  end

  # Calendar
  resources :calendar, only: [:index]

  # Reports
  resources :reports, only: [:index, :show]
  resources :report_sections, only: [:show]

  # Audit Trail
  resources :audit_versions, only: [:index, :show]

  # Office Rosters
  resources :rosters, only: [:index, :update, :create, :edit]
  resources :office_rosters, only: [:update, :create, :destroy]
  resources :shown_rosters, only: [:index]

  # bookings
  get "bookings/index"
  namespace :bookings do
  end
end
