class RouteType < ApplicationRecord
  validates :description, presence: true, uniqueness: true
end
