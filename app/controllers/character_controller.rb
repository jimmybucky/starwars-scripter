class CharacterController < BaseController
  get '/:character' do
    slug = params[:character]
    @character = CharacterFactory::by_slug(slug)

    # status 500
    redirect :not_found if @character.nil?

    @films = FilmFactory::all_with_scene_count_by_character(@character[:id])
    film_ids = @films.map { | film | film[:id] }
    
    characters = CharacterFactory::by_film(film_ids)
    # remove self
    @characters = characters.delete_if { | character | character[:id].eql?(@character[:id]) }
        
    @scripter_characters = CharacterFactory::by_character_and_film(@character[:id], film_ids.first)
    @scene = ScripterFactory::character_intro(@character[:name], film_ids.first, @films[0][:title], @films[0][:no_of_scenes])

    @title = @title.concat(" - #{ @character[:name] }")

    erb :character
  end
end