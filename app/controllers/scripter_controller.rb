require 'json'

class ScipterController < BaseController  
  get '/intro-scene' do
    # GET /intro-scene?id=1&command=next
    scene_id = params['id'].to_i
    command = params['command'].to_s

    index = ScripterFactory::calculate_intro_index(scene_id, command)
    scene = ScripterFactory::index_intro(index)

    content_type :json
    return JSON.generate(scene)
  end

  get '/characters-by-film-and-character' do
    # GET /characters-by-film-and-character?film=starwars&character=han-solo
    film_code = params['film']
    character_slug = params['character']

    film = FilmFactory::by_code(film_code)
    character = CharacterFactory::by_slug(character_slug)

    redirect :not_found if (character.nil? || film.nil?)

    characters = CharacterFactory::by_character_and_film(character[:id], film[:id])

    content_type :json
    return JSON.generate(characters)
  end

  # had to include scene id to code around ROTJ scene issue
  # scene 20 is missing and there is a 44 and 44A
  # see script-handler test code
  get '/film-scene' do
    # /film-scene?film=starwars&index=1&id=1&command=next
    film_code = params['film'].to_s
    scene_id = params['id'].to_i
    command = params['command'].to_s

    film = FilmFactory::by_code(film_code);

    redirect :not_found if (film.nil?)

    scenes = SceneFactory::all_by_film(film[:id])
    scene = self.get_scene(scene_id, command, scenes)

    return self.film_intro(film, scenes.count) if scene.nil?

    scene[:scene_events] = SceneFactory::scene_events_by_scene_id(scene[:id])
    scene[:scene_index] = scene[:number]
    # ROTJ fix 
    scene[:number] = "44A" if scene[:id].eql?(808)
    scene[:scene_count] = scenes.count
    scene[:display] = "#{ scene[:number] } of #{ scenes.count }"

    content_type :json
    return JSON.generate(scene)
  end

  get '/character-scene' do
    # GET /scene/character-scene?character=luke-skywalker&film=starwars&selectedcharacter=han-solo&id=1&command=next
    character_slug = params['character'].to_s
    selected_character_slug = params['selectedcharacter'].to_s
    film_code = params['film'].to_s
    scene_id = params['id'].to_i
    command = params['command'].to_s

    film = FilmFactory::by_code(film_code);
    character = CharacterFactory::by_slug(character_slug)
    
    redirect :not_found if (film.nil? || character.nil?)
    
    scenes = self.get_character_scenes(character[:id], film[:id], selected_character_slug)    
    scene = self.get_scene(scene_id, command, scenes)

    return self.character_intro(character[:name], film[:id], film[:title], scenes.count) if scene.nil?

    scene[:scene_events] = SceneFactory::scene_events_by_scene_id(scene[:id])
    scene_index = scenes.index { | index_scene | index_scene[:id].eql?(scene[:id]) }

    scene[:scene_index] = (scene_index + 1)
    scene[:scene_count] = scenes.count
    scene[:display] = "#{ (scene_index + 1) } of #{ scenes.count }"

    content_type :json
    return JSON.generate(scene)
  end

  private

  def film_intro(film, scene_count)
    scene = ScripterFactory::film_intro(film[:title], film[:full_title], film[:written_by], film[:id], scene_count)

    content_type :json
    return JSON.generate(scene)
  end

  def character_intro(name, film_id, film, scene_count)
    scene = ScripterFactory::character_intro(name, film_id, film, scene_count)

    content_type :json
    return JSON.generate(scene)
  end

  def get_character_scenes(character_id, film_id, selected_character_slug)
    return SceneFactory::by_character_and_film(character_id, film_id) if selected_character_slug.eql?("all")

    selected_character = CharacterFactory::by_slug(selected_character_slug)

    return SceneFactory::by_character_and_film_and_character(character_id, film_id, selected_character[:id])
  end

  def get_scene(scene_id, command, scenes)
    return scenes.first if command.eql?("first")
    return scenes.last if command.eql?("last")

    return scenes.reverse.find { | scene | scene[:id] < scene_id } if command.eql?("prev")
    return scenes.find { | scene | scene[:id] > scene_id } if command.eql?("next")

    return scenes.reverse.select { | scene | scene[:id] < scene_id }[9] if command.eql?("prevTen")
    return scenes.select { | scene | scene[:id] > scene_id }[9] if command.eql?("nextTen")
  end
end