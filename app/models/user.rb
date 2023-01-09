class User < ApplicationRecord
  has_paper_trail
  # Keep track of ransack search parameters to reset after edit for example
  kredis_hash :index_settings
  kredis_hash :index_searches

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :trackable

  has_person_name         
end
