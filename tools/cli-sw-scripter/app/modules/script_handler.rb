require_relative "../config/script_event_types"

require_relative "../classes/script_string"
require_relative "../classes/script_film"
require_relative "../classes/script_scene"

module SWScriptHandler
  include ScriptEventType
  
  CHARACTER_VOICE = "'S VOICE"

  def self.generate_script_data(script_raw, args)
    page_number = 1
    scene_number = 1

    current_scene = nil
    current_character = nil
    character_emphasis = nil
    character_voice = nil

    film = ScriptFilm.new(args)

    script_raw.each do | line |
      next if line.strip.empty?

      if line.is_scene?
        scene_number = line.to_i  

        scene_ext = ["INT./EXT.", "EXT./INT.", "INT.", "EXT."].find { | ext | line.include?(ext) } 
        
        title = (scene_ext.nil?) ? line : line.gsub(scene_ext, "")
        title = title.gsub(scene_number.to_s, "")

        current_scene = ScriptScene.new(scene_number.to_i, scene_ext, title.strip, page_number)
        film.add_scene(current_scene)

        next
      end

      next page_number = (line.to_i + 1) if line.is_page_number?
      # skip all initial text until first scene set
      next if film.scenes.empty?

      if line.is_character?
        name, character_emphasis = self.extract_character_emphasis(line)
        name, character_voice = self.extract_character_voice(name)

        current_character = film.find_character(name)
        
        if current_character.nil?
          current_character = name
          film.add_character(current_character)
        end
        next current_scene.add_character(current_character)
      end
      
      next current_scene.add_scene_text(line) if line.is_scene_text?

      current_scene.add_character_text(line, current_character, character_emphasis, character_voice)
    end
    return film
  end

  private

  def self.extract_character_voice(name)
    return name, false unless name.include?(CHARACTER_VOICE)
    return name.sub(CHARACTER_VOICE, ""), true
  end

  def self.extract_character_emphasis(name)
    return name.strip, nil unless name.include?("(")
    
    index = name.index("(")

    filtered_name = name.slice(0, index).strip
    emphasis = name.slice(index, (name.length - 1)).strip

    return filtered_name, emphasis
  end
end
