module CharacterFactory
  def self.active_characters
    characters = Character.where(:active => true)
    return characters.map { | character | self.to_hash(character) }
  end

  def self.no_of_characters_by_film(film_id)
    return Character.includes(:scenes)
      .where(:scenes => { :film_id => film_id })
      .distinct.count(:id)
  end

  def self.by_film(film_id)
    characters = Character.joins(:scenes)
      .where(:scenes => { :film_id => film_id }, :characters => { :active => true })
      .group(:characters => :id)

    return nil if characters.nil?
    return characters.map { | character | self.to_hash(character) }
  end

  def self.by_character_and_film(character_id, film_id)
     characters = Character.joins(:scene_events)
      .where(:scene_events => { :scene_id => Scene.select(:id).joins(:scene_events)
        .where(:scenes => { :film_id => film_id }, :scene_events => { :character_id => character_id } )})
      .where.not(:characters => { :id => character_id })
      .group(:characters => :id)
    
    return characters.map { | character | self.to_hash(character) }
  end

  def self.by_slug(slug)
    return self.yoda_easter_egg if slug.eql?("yoda")
    
    character = Character.where(:slug => slug).first
    
    return nil if character.nil?
    return self.to_hash(character)
  end

  private

  def self.to_hash(character)
    return {
      :id => character[:id],
      :script_name => character[:script_name],
      :name => character[:name],
      :slug => character[:slug],
      :image => character[:image]
    }
  end

  def self.yoda_easter_egg
    yoda = Character.where(:slug => "yoda").first
    
    yoda = self.to_hash(yoda)
    yoda[:image] = "yoda"
    yoda[:name] = yoda[:name].concat(" (Lightsaber)")

    return yoda
  end
end