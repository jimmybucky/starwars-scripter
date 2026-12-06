require_relative "./config/film_mappings"
require_relative "./modules/script_handler"

module FilmGenerator
  def self.read_text_file(path)
    file = File.open(path)
    file.readlines.map(&:chomp)
  end

  def self.script_to_film(film)
    mapping = FilmMappings::MAPPINGS.find { | film_mapping | film_mapping[:key].eql?(film) }
    script = mapping[:script]
    
    script_path = File.expand_path(File.join(File.dirname(__FILE__), "../scripts", script))
    script_raw = self.read_text_file(script_path)

    return SWScriptHandler::generate_script_data(script_raw, mapping)
  end
end