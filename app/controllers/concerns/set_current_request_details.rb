module SetCurrentRequestDetails
  extend ActiveSupport::Concern

  included do
    before_action :set_current_attributes,
      if: -> { current_user.present? }
  end

  private

  def set_current_attributes
    Current.user = current_user
    Current.user_schedule_tabs = current_user.user_schedule_tabs.includes(:schedule_tab).order(position: :asc)
    Current.organisation = Organisation.first
  end
end
