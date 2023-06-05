module SetCurrentRequestDetails
  extend ActiveSupport::Concern

  included do
    before_action :set_current_attributes,
      if: -> { current_user.present? }
  end

  private

    def set_current_attributes
      Current.user = current_user
    end
end