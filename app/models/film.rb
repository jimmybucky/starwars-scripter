class Film < ActiveRecord::Base
  include Films

  validates_presence_of :key, :code, :title, :full_title, :year, :number, :no_of_pages, :written_by, :intro_crawl

  enum :key, { STARWARS => STARWARS, EMPIRE => EMPIRE, JEDI => JEDI }
  has_many :scenes, dependent: :destroy
  
  has_many :scene_events, through: :scenes
end