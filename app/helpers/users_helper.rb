module UsersHelper
  def display_restricted_locations(locations, user)
    locations.select { |l| l.id.in?(user.restricted_locations) }.map { |l| l.name }.join(", ")
  end
end
