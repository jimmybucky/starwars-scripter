require_relative "./config/script_films"
require_relative "./config/character_mappings"
require_relative "./config/script_event_types"

require_relative "./modules/script_terminal"
require_relative "./generator"

class SWScripterRouter
  include ScriptEventType
  include ScriptTerminal
  
  EXIT_COMMAND = "x"

  def start
    self.run_interface_mode
  end

  def run_interface_mode
    @films = []
    @scene = 1
    @film = ScriptFilms::STARWARS

    main_menu(self.film, @scene)

    self.get_command do | command |
      break if command.eql?(EXIT_COMMAND)

      next main_menu(self.film, @scene) if command.eql?("m")
      next self.change_film if command.eql?("z")
      
      next self.show_scenes if command.eql?("a")
      next self.show_all_characters if command.eql?("f")
      
      next self.show_scene_events if command.eql?("e")
      next self.show_scene_characters if command.eql?("c")
      
      next self.next_scene if command.eql?("n")
      next self.previous_scene if command.eql?("p")

      next self.change_scene if command.eql?("s")
      # next self.create_character_mappings if command.eql?("q")
      
      invalid_input
    end
    exit
  end
  
  private
  
  def get_command
    loop { yield get_input }
  end

  def generate_film(film)
    return FilmGenerator::script_to_film(film)
  end

  def show_scene_events
    show_scene(self.current_scene)

    self.current_scene.scene_events.each do | scene_event |
      next show_scene_text(scene_event[:text]) if scene_event[:type].eql?(SCENE_TEXT)
      show_scene_character(scene_event)
    end
  end

  def show_scenes
    self.scenes.each { | scene | show_scene(scene) }
  end

  def show_scene_characters
    self.current_scene.characters.each { | character | show_character(character) }
  end

  def show_all_characters
    self.film.characters.each { | character | show_character(character) }
  end

  def change_film
    film_menu(self.film, @scene)

    input = get_input
    new_film = { s: ScriptFilms::STARWARS, e: ScriptFilms::EMPIRE, j: ScriptFilms::JEDI }[input.to_sym]
    
    return invalid_input if new_film.nil?

    @film = new_film
    set_film(self.film.to_s)
  end

  def film
    return @films[(@film)] ||= self.generate_film(@film)
  end

  def scenes
    return self.film.scenes
  end

  def current_scene
    return self.scenes[@scene - 1]
  end

  def next_scene
    return invalid_input if (@scene + 1) > self.film.no_of_scenes
    @scene += 1
    self.show_scene_events
  end

  def previous_scene
    return invalid_input if (@scene - 1) < 1
    @scene -= 1
    self.show_scene_events
  end
  
  def self.all_characters
    star_wars = self.generate_film(ScriptFilms::STARWARS).characters
    empire = self.generate_film(ScriptFilms::EMPIRE).characters
    jedi = self.generate_film(ScriptFilms::JEDI).characters

    # include R2D2 as a character
    return ["ARTOO"].concat(star_wars).concat(empire).concat(jedi).uniq
  end
  
  def self.create_character_mappings
    self.all_characters.each do | character |
      puts "{\n\tscript_name: \"#{ character }\",\n\tname: \"\",\n\timage: \"\",\n\taliases: [],\n\tcategories: []\n},"
    end
  end

  def change_scene
    scene_menu(self.film.no_of_scenes)
    scene = get_input

    # /\A[-+]?[0-9]+\z/
    return invalid_input unless /\A\d+\z/.match(scene)
    return invalid_input if (scene.to_i > self.film.no_of_scenes)

    @scene = scene.to_i
    set_scene(scene.to_i)
  end
end