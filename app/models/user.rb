class User < ApplicationRecord
  SCHEDULE_ABSENCE_TOGGLE = "schedule_absence_toggle"

  has_paper_trail

  # Keep track of ransack search parameters to reset after edit for example
  kredis_hash :index_settings
  kredis_hash :index_searches
  kredis_hash :page_toggles, typed: :boolean

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable and :omniauthable
  devise :invitable, :database_authenticatable, :registerable,
    :recoverable, :rememberable, :validatable, :trackable, :invitable

  # Add password strength validation
  validate :password_complexity

  has_person_name

  has_many :user_schedule_tabs, dependent: :destroy

  before_save :set_access_based_on_employee_only

  # this method is called by devise to check for "active" state of the model
  def active_for_authentication?
    # remember to call the super
    # then put our own check to determine "active" state using
    # the "active" column we added
    super and active?
  end

  def get_toggle_setting(key)
    page_toggles[key] || false
  end

  def update_toggle_setting(key)
    value = get_toggle_setting(key)
    page_toggles.update(key => !value)
  end

  def has_restricted_locations?
    restricted_locations.compact.any?
  end

  def can_select_all_locations?
    !has_restricted_locations?
  end

  def has_pending_invitation?
    invitation_created_at.present? && invitation_accepted_at.nil?
  end

  private

  def password_complexity
    if password.present? && !password.match(/^(?=.*[A-Z])(?=.*[a-z])(?=.*\d).{8,}$/)
      errors.add :password, "Password must include at least one uppercase letter, one lowercase letter, one digit, and one special character."
    end
  end

  def set_access_based_on_employee_only
    if employee_only?
      self.admin = false
      self.read_only = false
      self.report_viewer = false
    end
  end
end
