class SceneEvent < ActiveRecord::Base
  validates_presence_of :scene_event_type, :scene_event_index, :text

  belongs_to :scene
  belongs_to :character, optional: true

  enum :scene_event_type, { scene_text: 0, character_text: 1 }
end