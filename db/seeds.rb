require_relative "../tools/cli-sw-scripter/app/generator"

require_relative "../app/config/films"

require_relative "../app/models/film"
require_relative "../app/models/scene"
require_relative "../app/models/scene_event"
require_relative "../app/models/character"
# require_relative "../app/models/alias"

include Films

def add_film(film)
  return Film.find_or_create_by!(
    key: film.key,
    code: film.code,
    title: film.title, \
    full_title: film.full_title, \
    year: film.year, \
    number: film.number, \
    no_of_pages: film.no_of_pages, \
    draft: film.draft, \
    draft_date: film.draft_date, \
    written_by: film.written_by, \
    intro_crawl: film.intro_crawl
  )
end

# set character to active if details in the character mappings have been added
def add_character(character)
  active = !character[:name].to_s.empty?
  name = (active) ? character[:name] : character[:script_name].to_s.split.map(&:capitalize).join(' ')
  slug = name.downcase.gsub(" ", "-").gsub("#", "")
  image = (character[:image].to_s.empty?) ? nil : character[:image]

  return Character.find_or_create_by!(
    script_name: character[:script_name], \
    name: name, \
    slug: slug, \
    image: image, \
    active: active
  )
end

# def add_character_alias(name, character)
#   return character.aliases.find_or_create_by!(name: name)
# end

def find_character(script_name)
  return Character.where(script_name: script_name).first
end

def add_scene(scene, film)
  return film.scenes.find_or_create_by!(
    number: scene.number, \
    ext: scene.ext, \
    title: scene.title, \
    page_number: scene.page_number
  )
end

def add_scene_event(scene_event, scene)
  character = self.find_character(scene_event[:character]) unless scene_event[:character].nil? 
  character_id = (character.nil?) ? nil : character.id

  return scene.scene_events.find_or_create_by!(
    text: scene_event[:text], \
    character_id: character_id, \
    scene_event_type: scene_event[:type].to_sym, \
    scene_event_index: scene_event[:index], \
    emphasis: scene_event[:emphasis], \
    voice: scene_event[:voice]
  )
end

def seed_film(film)
  puts "****************************************"
  puts " adding film: #{ film.title }"
  puts "****************************************"
  
  db_film = self.add_film(film)

  puts " adding characters"
  film.characters_with_mappings.each do | character |
    db_character = self.add_character(character)
    # character[:aliases].each { | name | self.add_character_alias(name, db_character) } unless character[:aliases].empty?
  end

  puts " adding scenes"
  film.scenes.each do | scene |
    db_scene = self.add_scene(scene, db_film)
    scene.scene_events.each { | scene_event | self.add_scene_event(scene_event, db_scene) }
  end
  puts "\n film added: #{ film.title }"
end

# [ScriptFilms::STARWARS, ScriptFilms::EMPIRE, ScriptFilms::JEDI].each do | film |
[STARWARS, EMPIRE, JEDI].each do | film |
  self.seed_film(FilmGenerator::script_to_film(film))
end
