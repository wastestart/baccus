module SelectHelper
  def locations_for_select(selected = nil)
    Location.where(active: true).or(Location.where(id: selected)).order(:name).map { |location| [location.name, location.id] }
  end  
end
