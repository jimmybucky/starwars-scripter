module ScripterFactory
  def self.film_intro(title, full_title, written_by, film_id, scene_count)
    scene = self.create_scene(title.upcase, film_id, scene_count)
    
    scene[:scene_events] = [
      self.create_scene_event("<br />"),
      self.create_scene_event(title.upcase),
      self.create_scene_event("<br />"),
      self.create_scene_event(full_title),
      self.create_scene_event("<br />"),
      self.create_scene_event("written by"),
      self.create_scene_event(written_by)
    ]
    return scene
  end

  def self.character_intro(name, film_id, film, scene_count)
    scene = self.create_scene(name.upcase, film_id, scene_count)
    
    scene[:scene_events] = [
      self.create_scene_event("<br />"),
      self.create_scene_event("scenes for #{ name }".upcase),
      self.create_scene_event("<br />"),
      self.create_scene_event("for #{ film }".upcase),
      self.create_scene_event("<br />"),
      self.create_scene_event("Use the buttons below to change film"),
      self.create_scene_event("or to filter scenes by character"),
      self.create_scene_event("<br />")
    ]
    return scene
  end

  def self.index_intro(index)
    scenes = []
    scene_count = 2

    scene = self.create_scene("STAR WARS SCRIPTER", 0, scene_count)
    
    scene[:scene_events] = [
      self.create_scene_event("<br />"),
      self.create_scene_event("This is the Scripter"),
      self.create_scene_event("The Scripter is used to read the scripts. The Scripter controls work as follows:"),
      self.create_scene_event("> - Next Scene"),
      self.create_scene_event("< - Previous Scene"),
      self.create_scene_event(">> - Ten Scenes Forward"),
      self.create_scene_event("<< - Ten Scenes back"),
      self.create_scene_event("first - First Scene"),
      self.create_scene_event("last - Last Scene"),
      self.create_scene_event("<br />"),
      self.create_scene_event("Please click Next")
    ]
    scenes << scene

    scene = self.create_scene("EXT./INT. SCENE LOCATION", 0, scene_count, 1, "SCENE NUMBER", "1 of 2")

    scene[:scene_events] = [
      self.create_scene_event("<br />"),
      self.create_scene_event("The Scripter breaks each Film down Scene by Scene."),
      self.create_scene_event("<br />"),
      self.create_scene_event("The header displays the location of the Scene along with whether the scene is Internal of External (INT./EXT.)."),
      self.create_scene_event("On the rigt of the header is the current scene Number whilst the display at the bottom shows the amount of scenes"),
      self.create_scene_event("loaded in the Scripter along with it's current index."),
      self.create_scene_event("<br />"),
      self.create_scene_event("For Films the index and the scene number will be the same but in the character Scripter it will represent the index"),
      self.create_scene_event("of the character scenes loaded in the Scriper, so the scene number and Index will usually be different."),
      self.create_scene_event("<br />"),
      self.create_scene_event("Please click Next")
    ]
    scenes << scene

    scene = self.create_scene("STAR WARS SCRIPTER", 0, scene_count, 2, 2, "2 of 2")

    scene[:scene_events] = [
      self.create_scene_event("<br />"),
      self.create_scene_event("If you want to read the script for Star Wars, The Empire Strikes Back or"),
      self.create_scene_event("Return of the Jedi, then click on the link in the tool bar."),
      self.create_scene_event("<br />"),
      self.create_scene_event("If you want to see specific scenes for a specific Character then go to the"),
      self.create_scene_event("Character section at the bottom of each page and click on the Character who's"),
      self.create_scene_event("scenes you'd like to view."),
      self.create_scene_event("<br />"),
      self.create_scene_event("Thank you for visiting this site and happy reading."),
    ]
    scenes << scene

    return scenes[index]
  end

  def self.calculate_intro_index(scene_id, command)
    return 0 if command.eql?('first')
    return 2 if command.eql?('last')
    return (scene_id - 1) if command.eql?('prev')
    return (scene_id + 1) if command.eql?('next')
  end

  private

  def self.create_scene(title, film_id, scene_count, scene_index = 0, number = "", display_text = "INTRO")
    return { 
      :id => scene_index, 
      :film_id => film_id,
      :number => number,
      :ext => nil,
      :title => title,
      :scene_index => scene_index,
      :scene_count => scene_count,
      :display => display_text,
      :scene_events => []
    }
  end

  def self.create_scene_event(text)
    return { 
        :scene_event_type => "intro_text",
        :text => text,
        :character => nil
      }
  end
end
