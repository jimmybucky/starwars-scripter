class FilmController < BaseController
  include Films
    
  get '/star-wars' do
    return self.view(STARWARS)
  end

  get '/empire-strikes-back' do
    return self.view(EMPIRE)
  end

  get '/return-of-the-jedi' do
    return self.view(JEDI)
  end
  
  private

  def view(key)
    @film = FilmFactory::by_key(key)
    
    @characters = CharacterFactory::by_film(@film[:id])
    @no_of_characters = CharacterFactory::no_of_characters_by_film(@film[:id])
    @scene_count = SceneFactory::count_by_film_id(@film[:id])
    
    @scene = ScripterFactory::film_intro(@film[:title], @film[:full_title], @film[:written_by], @film[:id], @scene_count)

    @title = @title.concat(" - #{ @film[:title] }")

    return erb :film
  end
end