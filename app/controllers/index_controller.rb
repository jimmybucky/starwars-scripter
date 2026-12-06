class IndexController < BaseController
  get '/' do
    @characters = CharacterFactory::active_characters
    @scene = ScripterFactory::index_intro(0)

    erb :index
  end

  get '/about' do
    @title = @title.concat(" - About")
    erb :about
  end
end