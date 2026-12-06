require 'sinatra/base'

class BaseController < Sinatra::Base
  ENV['RACK_ENV'] ||= "development"
  
  set :port, 1977
  set :public_folder, 'public'
  set :views, './views'
  set :layout, :layout

  configure :development do
    use Rack::Protection::HostAuthorization, permitted_hosts: ["localhost"]
  end

  configure :production do
    use Rack::Protection::HostAuthorization, permitted_hosts: ["starwars-scripter.net"]
  end
  
  not_found do
    @show_footer = false
    @title = @title.concat(" - Page Not Found")
    erb :not_found
  end

  before do
    @show_footer = true
    @title = "Star Wars Scripter"
  end
end
