class User < ApplicationRecord
  has_paper_trail
  # Keep track of ransack search parameters to reset after edit for example
  kredis_hash :index_settings
  kredis_hash :index_searches

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable and :omniauthable
  devise :invitable, :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :trackable, :invitable

  has_person_name         
end
