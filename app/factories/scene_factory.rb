module SceneFactory
  def self.count_by_film_id(film_id)
    return Scene.where(:film_id => film_id).count.to_i
  end

  def self.all_by_film(film_id)
    scenes = Scene.where(:film_id => film_id)
    return scenes.map { | scene | self.to_hash(scene) }
  end

  def self.by_film_id_and_scene_number(film_id, scene_number)
    scene = Scene.where(:film_id => film_id, :number => scene_number).first
    scene = self.to_hash(scene)

    scene[:scene_events] = self.scene_events_by_scene_id(scene[:id])
    return scene
  end

  def self.by_film_id_and_scene_id(film_id, scene_id)
    scene = Scene.where(:film_id => film_id, :id => scene_id).first
    scene = self.to_hash(scene)

    scene[:scene_events] = self.scene_events_by_scene_id(scene[:id])
    return scene
  end

  def self.scene_events_by_scene_id(scene_id)
    scene_events = SceneEvent.select("scene_events.*", "characters.script_name")
      .left_outer_joins(:character)
      .where(:scene_id => scene_id)
      .order(:scene_events => { :scene_event_index => :asc})
    
    return scene_events.map { | scene_event | self.scene_event_to_hash(scene_event) }
  end

  def self.by_character_and_film(character_id, film_id)
    scenes = Scene.joins(:scene_events)
      .where(:scenes => { :film_id => film_id }, :scene_events => { :character_id => character_id } )  
      .group(:scenes => :id)

    return scenes.map { | scene | self.to_hash(scene) }
  end

  def self.by_character_and_film_and_character(character_id, film_id, character_two_id)
    scenes = Scene.joins(:scene_events)
      .where(:scenes => { :film_id => film_id, :id => Scene.select(:id).joins(:scene_events)
        .where(:scenes => { :film_id => film_id }, :scene_events => { :character_id => character_two_id } ) }, 
        :scene_events => { :character_id => character_id } )
      .group(:scenes => :id)

    return scenes.map { | scene | self.to_hash(scene) }
  end

  private

  def self.to_hash(scene)
    return {
      :id => scene[:id].to_i,
      :film_id => scene[:film_id].to_i,
      :number => scene[:number].to_i,
      :ext => scene[:ext],
      :title => scene[:title],
      :page_number => scene[:page_number].to_i
    }
  end

  def self.scene_event_to_hash(scene_event)
    character = self.format_character_name(scene_event)

    return {
      :scene_event_type => scene_event[:scene_event_type],
      :text => scene_event[:text],
      :character => character
    }
  end

  def self.format_character_name(scene_event)
    character = scene_event[:script_name]
    
    character = character.concat("'S VOICE") if scene_event[:voice].eql?(1)
    character = character.concat(" #{ scene_event[:emphasis] }") unless scene_event[:emphasis].nil?
    
    return character
  end
end