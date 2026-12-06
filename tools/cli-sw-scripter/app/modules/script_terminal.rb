module ScriptTerminal
  def exit
    puts "exit"
  end

  def invalid_input
    puts "\n* invalid input *\n\n"
  end

  def set_film(film_title)    
    puts "\nmovie changed to: #{ film_title.to_s }\n\n"
  end

  def set_scene(scene)
    puts "\nscene changed to: #{ scene.to_s }\n\n"
  end

  def get_input
    print "starwars_scripter:$ "
    STDIN.gets.chomp()
  end

  def menu_title(film, scene)
    puts "=========================================="
    puts "      starwars script data generator"
    puts "=========================================="
    puts "    film: #{ film.to_s }"
    puts "    scene: #{ scene.to_s }"
    puts "\n"
    puts "    no of scenes: #{ film.no_of_scenes.to_s }"
    puts "    no of characters: #{ film.no_of_characters.to_s }"
    puts "    no of pages: #{ film.no_of_pages.to_s }"
  end
  
  def main_menu(film, scene)
    self.menu_title(film, scene)

    puts "------------------------------------------"
    puts " z. change film (starwars, empire, jedi)"
    puts "\n"
    puts " a. show all scenes"
    puts " f. show all characters"
    puts "\n"
    puts " e. show scene events"
    puts " c. show scene characters"
    puts "\n"
    puts " n. next scene"
    puts " p. previous scene"
    puts " s. change scene"
    puts "------------------------------------------"
    puts " m. show menu"
    puts " x. exit"
    puts "\n"
  end

  def film_menu(film, scene)
    self.menu_title(film, scene)

    puts "------------------------------------------"
    puts " s. starwars"
    puts " e. empire"
    puts " j. jedi"
    puts "\n"
  end

  def scene_menu(no_of_scenes)
    puts "\ntotal number of scenes: #{ no_of_scenes.to_s }\n\n"
    puts "enter scene number\n\n"
  end

  def show_character(character)
    puts character  
  end

  def show_scene(scene)
    puts scene
  end

  def show_scene_text(text)
    puts "\n#{ text }\n"
  end

  def show_scene_character(scene_event)
    name = scene_event[:character]
    text = scene_event[:text]

    emphasis = scene_event[:emphasis]
    voice = scene_event[:voice]

    name = (voice.eql?(true)) ? name.concat("'S VOICE") : name
    emphasis = (emphasis.nil?) ? "" : " #{ emphasis }"
    
    puts "\n#{ name }#{ emphasis }: #{ text }\n"
  end
end