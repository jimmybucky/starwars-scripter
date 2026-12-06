class Character < ActiveRecord::Base
  validates_presence_of :script_name, :name

  has_many :scene_events
  has_many :aliases

  has_many :scenes, through: :scene_events
end