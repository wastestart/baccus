class WasteType < ApplicationRecord
  validates :description, presence: true, uniqueness: true  
end
