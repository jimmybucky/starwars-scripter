class Scene < ActiveRecord::Base
  # validates_presence_of
  
  belongs_to :film
  has_many :scene_events, dependent: :destroy
end