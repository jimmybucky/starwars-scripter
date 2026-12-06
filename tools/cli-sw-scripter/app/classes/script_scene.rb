class ScriptScene
  attr_reader :number, :ext, :title, :page_number, :scene_text, :characters

  SCENE_TEXT = :scene_text
  CHARACTER_TEXT = :character_text

  def initialize(number, ext, title, page_number)
    @number = number
    @ext = ext
    @title = title
    @page_number = page_number
    
    @scene_text = []
    @characters = []
  end

  def add_character(character)
    @characters << character unless @characters.include?(character)
  end

  def add_scene_text(text)
    @scene_text << self.create_scene_text(nil, text, SCENE_TEXT)
  end

  def add_character_text(text, character, emphasis = nil, voice = false)
    @scene_text << self.create_scene_text(nil, text, CHARACTER_TEXT, character, emphasis, voice)
  end

  def to_s
    characters = (@characters.nil?) ? "" : " - CHARACTERS: #{ @characters.join(", ") }"
    return "#{ @number }. #{ @ext } - #{ @title }#{ characters }"
  end

  def scene_events
    return self.scene_text_to_events
  end

  private

  def create_scene_text(index, text, type, character = nil, emphasis = nil, voice = nil)
    return { index: index, text: text.strip, type: type, character: character, emphasis: emphasis, voice: voice }
  end

  def scene_text_to_events
    scene_events = []

    type = nil
    character = nil
    emphasis = nil
    voice = nil

    previous_type = nil
    previous_character = nil
    previous_emphasis = nil
    previous_voice = nil
    
    text = ""
    scene_event_index = 1

    @scene_text.each do | scene_text |
      type = scene_text[:type]
      character = scene_text[:character]
      emphasis = scene_text[:emphasis]
      voice = scene_text[:voice]
      
      if (!type.eql?(previous_type) || type.eql?(CHARACTER_TEXT) && !character.eql?(previous_character)) && !previous_type.nil?
        scene_events << self.create_scene_text(scene_event_index, text, SCENE_TEXT) if previous_type.eql?(SCENE_TEXT)
        scene_events << self.create_scene_text(scene_event_index, text, CHARACTER_TEXT, previous_character, previous_emphasis, previous_voice) if previous_type.eql?(CHARACTER_TEXT)
        
        text = ""
        scene_event_index += 1
      end

      text += (text.empty?) ? scene_text[:text] : " #{ scene_text[:text] }"

      previous_type = type
      previous_character = character
      previous_emphasis = emphasis
      previous_voice = voice
    end
    # add last item
    scene_events << self.create_scene_text(scene_event_index, text, SCENE_TEXT) if type.eql?(SCENE_TEXT)
    scene_events << self.create_scene_text(scene_event_index, text, CHARACTER_TEXT, character, emphasis, voice) if type.eql?(CHARACTER_TEXT)
    
    return scene_events
  end
end