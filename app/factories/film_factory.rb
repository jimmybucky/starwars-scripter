module FilmFactory
  def self.by_key(key)
    film = Film.where(:key => key).first
    return self.to_hash(film)
  end

  def self.by_code(code)
    film = Film.where(:code => code).first
    return self.to_hash(film)
  end

  def self.all_with_scene_count
    films = Film.select([:id, :title, :code], "COUNT(DISTINCT scenes.id) AS no_of_scenes")
      .joins(:scenes)
      .group(:films => :id)

      return films.map { | film |
      {
        :id => film.id,
        :title => film.title,
        :code => film[:code],
        :no_of_scenes => film.no_of_scenes        
      }}
  end

  def self.all_with_scene_count_by_character(character_id)
    films = self.all_with_scene_count

    character_films = Film.select([:id, :title, :code], "COUNT(DISTINCT scene_id) AS no_of_scenes")
      .joins(:scene_events)
      .where(:scene_events => { :character_id => character_id })
      .group(:films => :id)
    
    return character_films.map do | character_film |
      total_scenes = films.find { | film | film[:id].eql?(character_film.id) }[:no_of_scenes]
      {
        :id => character_film.id,
        :title => character_film.title,
        :code => character_film.code,
        :no_of_scenes => character_film.no_of_scenes,
        :total_scenes => total_scenes
      }
    end
  end

  private

  def self.to_hash(film)
    intro_crawl = self.format_intro_crawl(film[:intro_crawl])
    roman_numeral = self.very_lazy_roman_numeral_conversion(film[:number])
    draft_date = (film.draft_date.nil?) ? "" : film.draft_date.strftime("%d-%m-%Y")
    
    return {
      :id => film.id,  
      :key => film.key,
      :code => film.code,
      :title => film.title,
      :full_title => film.full_title,
      :year => film.year,
      :number => film.number,
      :roman_numeral => roman_numeral,
      :no_of_pages => film.no_of_pages,
      :draft => film.draft,
      :draft_date => draft_date,
      :written_by => film.written_by,
      :intro_crawl => intro_crawl
    }
  end

  def self.format_intro_crawl(intro_crawl)
    return intro_crawl.split("\n\n").map { | paragraph | paragraph.split("\n").join(" ") }  
  end

  def self.very_lazy_roman_numeral_conversion(number)
    return "IV" if number.eql?(4)
    return "V" if number.eql?(5)
    return "VI" if number.eql?(6)
  end
end