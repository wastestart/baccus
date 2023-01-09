class AuditVersion < ApplicationRecord
  self.primary_key = :id
  has_person_name
end
