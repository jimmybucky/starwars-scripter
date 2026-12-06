require_relative "../config/character_mappings"

class ScriptFilm
  attr_reader :key, :code, :title, :full_title, :year, :number, :draft, :draft_date, :written_by, \
    :intro_crawl, :scenes, :characters

  def initialize(args)
    @key = args[:key]
    @code = args[:code]
    @title = args[:title]
    @full_title = args[:full_title]

    @year = args[:year]
    @number = args[:number]
    
    @draft = args[:draft]
    @draft_date = args[:date]
    @written_by = args[:written_by]

    @intro_crawl = args[:intro_crawl]

    @characters = []
    @scenes = []
  end

  def add_scene(scene)
    @scenes << scene
  end

  def no_of_scenes
    return @scenes.count
  end

  def no_of_pages
    return @scenes.last.page_number
  end

  def add_character(character)
    @characters << character
  end

  def find_character(name)
    return @characters.find { | character | character.eql?(name) }
  end

  def no_of_characters
    return @characters.count
  end

  def characters_with_mappings
    return @characters.map { | character | CharacterMappings::MAPPINGS.find { | mapping | mapping[:script_name].eql?(character) } }
  end

  def to_s
    return @title
  end
end