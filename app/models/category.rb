class Category < ActiveRecord::Base
  include Categories
  
  validates_presence_of :key
  
  enum :key, { 
    REBEL => REBEL,
    IMPERIAL => IMPERIAL,
    GANGSTER => GANGSTER,
    BOUNTY_HUNTER => BOUNTY_HUNTER,
    JEDI_KNIGHT => JEDI_KNIGHT,
    JEDI_MASTER => JEDI_MASTER,
    DARK_SIDE => DARK_SIDE,
    FIGHTER_PILOT => FIGHTER_PILOT,
    PILOT => PILOT,
    SMUGGLER => SMUGGLER,
    GAMBLER => GAMBLER,
    DROID => DROID
  }

  belongs_to :character
end