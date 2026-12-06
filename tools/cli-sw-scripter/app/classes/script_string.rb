class ::String
  # page number: 1.
  def is_page_number?
    line = self.strip
    page_number = line.to_i
    
    return false if page_number == 0
    return (line == "#{ page_number.to_s }.")
  end
  
  # scene: 483   INT. MASSASSI OUTPOST - MAIN THRONE ROOM                483
  # scene: 484   END CREDITS OVER STARS                                  484
  def is_scene?
    scene_number = self.strip.to_i
    
    return false if scene_number == 0
    return (self.split(" ").count(scene_number.to_s) > 1)
  end

  #                           HAN
  #                           HAN (CONT’D)
  def is_character?
    line = self.strip
    
    return false if line.eql?("(MORE)")
    return false if line.empty?
    return false if line.to_i > 0
    # to filter the odd exceptions: FADE OUT:
    return (line.eql?(line.upcase) && !line.include?(":") && !line.include?("EXT.")) && self.indentation_count > 15
  end

  #              Did you hear that? They've shut
  #              down the main reactor. We'll be
  #              destroyed for sure. This is
  #              madness!
  def is_character_text?
    return false if self.strip.eql?("(MORE)")
    return (self.indentation_count > 15 && self.indentation_count < 23) && !self.upcase
  end

  #     Rebel troopers rush past the robots and take up positions in
  #     the main passageway. They aim their weapons toward the door.
  def is_scene_text?
    return self.indentation_count < 9
  end

  private

  def indentation_count
    return 0 if self.empty?

    self.each_char.with_index do | char, index |
      next if char.eql?(" ")
      return index
    end
    return 0
  end
end