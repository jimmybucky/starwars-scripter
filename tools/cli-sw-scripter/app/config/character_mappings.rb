require_relative "character_categories"

module CharacterMappings
  include CharacterCategories
  
  MAPPINGS = [{
    script_name: "ARTOO",
    name: "",
    image: "",
    aliases: ["Artoo"],
    categories: [REBEL, DROID]
  },
  {
    script_name: "THREEPIO",
    name: "",
    image: "",
    aliases: ["Threepio"],
    categories: [REBEL, DROID]
  },
  {
    script_name: "LUKE",
    name: "Luke Skywalker",
    image: "luke",
    aliases: ["Luke", "Skywalker", "Red Five", "kid"],
    categories: [REBEL, JEDI_KNIGHT, FIGHTER_PILOT]
  },
  {
    script_name: "IMPERIAL OFFICER",
    name: "",
    image: "",
    aliases: [],
    categories: [IMPERIAL]
  },
  {
    script_name: "VADER",
    name: "Darth Vader",
    image: "vader",
    aliases: ["Vader", "Lord Vader", "Anakin Skywalker"],
    categories: [IMPERIAL, DARK_SIDE, JEDI_KNIGHT, FIGHTER_PILOT]
  },
  {
    script_name: "REBEL OFFICER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "TROOPER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "CHIEF PILOT",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "CAPTAIN",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "WOMAN",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "FIXER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "CAMIE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "BIGGS",
    name: "",
    image: "",
    aliases: [],
    categories: [REBEL, FIGHTER_PILOT]
  },
  {
    script_name: "DEAK",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "LEIA",
    name: "Princess Leia",
    image: "leia",
    aliases: ["Leia Organa"],
    categories: [REBEL]
  },
  {
    script_name: "COMMANDER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "SECOND OFFICER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "FIRST TROOPER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "SECOND TROOPER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "BERU",
    name: "",
    image: "",
    aliases: ["Beru"],
    categories: []
  },
  {
    script_name: "OWEN",
    name: "",
    image: "",
    aliases: ["Owen"],
    categories: []
  },
  {
    script_name: "BEN",
    name: "",
    image: "",
    aliases: ["Obi-Wan", "Ben", "Ben Kenobi"],
    categories: [JEDI_KNIGHT, JEDI_MASTER]
  },
  {
    script_name: "TAGGE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "MOTTI",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "TARKIN",
    name: "Govenor Tarkin",
    image: "tarkin",
    aliases: ["Grand Moff Tarkin"],
    categories: [IMPERIAL]
  },
  {
    script_name: "BARTENDER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "CREATURE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "HUMAN",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "HAN",
    name: "Han Solo",
    image: "han",
    aliases: ["Han", "Solo", "Pirate"],
    categories: [REBEL, SMUGGLER, PILOT]
  },
  {
    script_name: "GREEDO",
    name: "",
    image: "",
    aliases: [],
    categories: [BOUNTY_HUNTER]
  },
  {
    script_name: "SPEEDER LOT",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "JABBA",
    name: "Jabba the Hutt",
    image: "jabba",
    aliases: ["Jabba"],
    categories: [GANGSTER]
  },
  {
    script_name: "OFFICER CASS",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "OFFICER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "INTERCOM VOICE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "GANTRY OFFICER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "TROOPER VOICE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "FIRST OFFICER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "WILLARD",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "DODONNA",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "GOLD LEADER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "WEDGE",
    name: "",
    image: "",
    aliases: ["Wedge"],
    categories: [REBEL, FIGHTER_PILOT]
  },
  {
    script_name: "MAN",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "RED LEADER",
    name: "",
    image: "",
    aliases: [],
    categories: [REBEL, FIGHTER_PILOT]
  },
  {
    script_name: "CHIEF",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "MASSASSI INTERCOM VOICE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "RED TEN",
    name: "",
    image: "",
    aliases: [],
    categories: [REBEL, FIGHTER_PILOT]
  },
  {
    script_name: "RED SEVEN",
    name: "",
    image: "",
    aliases: [],
    categories: [REBEL, FIGHTER_PILOT]
  },
  {
    script_name: "PORKINS",
    name: "",
    image: "",
    aliases: [],
    categories: [REBEL, FIGHTER_PILOT]
  },
  {
    script_name: "RED NINE",
    name: "",
    image: "",
    aliases: [],
    categories: [REBEL, FIGHTER_PILOT]
  },
  {
    script_name: "RED ELEVEN",
    name: "",
    image: "",
    aliases: [],
    categories: [REBEL, FIGHTER_PILOT]
  },
  {
    script_name: "ASTRO-OFFICER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "CONTROL OFFICER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "GOLD FIVE",
    name: "",
    image: "",
    aliases: [],
    categories: [REBEL, FIGHTER_PILOT]
  },
  {
    script_name: "GOLD TWO",
    name: "",
    image: "",
    aliases: [],
    categories: [REBEL, FIGHTER_PILOT]
  },
  {
    script_name: "WINGMAN",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "SPEAKER VOICE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "DEATH STAR INTERCOM VOICE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "BASE VOICE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "TECHNICIAN",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "RIEEKAN",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "DECK OFFICER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "ASSISTANT OFFICER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "LIEUTENANT",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "DERLIN",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "ZEV",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "ANNOUNCER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "SENIOR CONTROLLER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "PIETT",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "OZZEL",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "REBEL CAPTAIN",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "REBEL FIGHTER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "MEDICAL DROID",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "CONTROLLER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "VEERS",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "HOBBIE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "PILOTS",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "WOMAN CONTROLLER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "DACK",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "TRENCH OFFICER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "JANSON",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "HEAD CONTROLLER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "PILOT",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "STRANGE VOICE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "NEEDA",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "EMPEROR",
    name: "",
    image: "",
    aliases: ["The Emperor"],
    categories: [IMPERIAL, DARK_SIDE]
  },
  {
    script_name: "YODA",
    name: "",
    image: "",
    aliases: ["Master Yoda"],
    categories: [JEDI_MASTER]
  },
  {
    script_name: "FIRST CONTROLLER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "SECOND CONTROLLER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "BOBA FETT",
    name: "Boba Fett",
    image: "boba",
    aliases: [],
    categories: [BOUNTY_HUNTER]
  },
  {
    script_name: "TRACKING OFFICER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "COMMUNICATIONS OFFICER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "LANDO",
    name: "Lando Calrissian",
    image: "lando",
    aliases: ["Lando", "Calrissian"],
    categories: [GAMBLER, PILOT, REBEL]
  },
  {
    script_name: "SECOND THREEPIO",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "IMPERIAL SOLDIER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "SHUTTLE CAPTAIN",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "DEATH STAR CONTROLLER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "OPERATOR",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "JERJERROD",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "BIB",
    name: "",
    image: "",
    aliases: [],
    categories: [GANGSTER]
  },
  {
    script_name: "NINEDENINE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "OOLA",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "BOUSHH",
    name: "",
    image: "",
    aliases: ["Leia"],
    categories: [BOUNTY_HUNTER]
  },
  {
    script_name: "MON MOTHMA",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "ACKBAR",
    name: "",
    image: "",
    aliases: [],
    categories: [REBEL]
  },
  {
    script_name: "GENERAL MADINE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "VOICE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "PILOT VOICE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "SCOUT #1",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "SCOUT #2",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "GUARD",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "SCOUT",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "GRAY LEADER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "GREEN LEADER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "REBEL PILOT",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "STORMTROOPER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "BUNKER COMMANDER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "RED TWO",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "RED THREE",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "NAVIGATOR",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "Y-WING PILOT",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "PILOT #2",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "CONTROL ROOM COMMANDER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "SECOND COMMANDER",
    name: "",
    image: "",
    aliases: [],
    categories: []
  },
  {
    script_name: "ANAKIN",
    name: "",
    image: "",
    aliases: [],
    categories: []
  }]
end
