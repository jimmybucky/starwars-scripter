require_relative "./script_films"

module FilmMappings
  MAPPINGS = [
    {
      :key => ScriptFilms::STARWARS,
      :code => "starwars",
      :title => "Star Wars",
      :full_title => "STAR WARS EPISODE IV A NEW HOPE FROM THE JOURNAL OF THE WHILLS",
      :year => 1977,
      :number => 4,
      :script => "01_star_wars_1977.txt",
      :draft => 4,
      :date => "January 15, 1976",
      :written_by => "George Lucas",
      :intro_crawl => <<~CRAWL
        It is a period of civil war.
        Rebel spaceships, striking
        from a hidden base, have
        won their first victory
        against the evil Galactic
        Empire.

        During the battle, Rebel
        spies managed to steal
        secret plans to the Empire's
        ultimate weapon, the
        Death Star, an armored
        space station with enough
        power to destroy an entire
        planet.

        Pursued by the Empire's
        sinister agents, Princess
        Leia races home aboard her
        starship, custodian of the
        stolen plans that can save
        her people and restore
        freedom to the galaxy...
      CRAWL
    },
    {
      :key => ScriptFilms::EMPIRE,
      :code => "empire",
      :title => "The Empire Strikes Back",
      :full_title => "STAR WARS EPISODE V THE EMPIRE STRIKES BACK", 
      :year => 1980,
      :number => 5,
      :script => "02_the_empire_strikes_back_1980.txt",
      :draft => "",
      :date => "",
      :written_by => "Lawrence Kasdan and Leigh Brackett (From a story by George Lucas)",
      :intro_crawl => <<~CRAWL
        It is a dark time for the
        Rebellion. Although the Death
        Star has been destroyed,
        Imperial troops have driven the
        Rebel forces from their hidden
        base and pursued them across
        the galaxy.

        Evading the dreaded Imperial
        Starfleet, a group of freedom
        fighters led by Luke Skywalker
        has established a new secret
        base on the remote ice world
        of Hoth.

        The evil lord Darth Vader,
        obsessed with finding young
        Skywalker, has dispatched
        thousands of remote probes into
        the far reaches of space....
      CRAWL
    },
    {
      :key => ScriptFilms::JEDI,
      :code => "jedi",
      :title => "Return of the Jedi",
      :full_title => "STAR WARS EPISODE VI RETURN OF THE JEDI",
      :year => 1983,
      :number => 6,
      :script => "03_return_of_the_jedi_1983.txt",
      :draft => "3",
      :date => "",
      :written_by => "Lawrence Kasdan and George Lucas",
      :intro_crawl => <<~CRAWL
        Luke Skywalker has returned to
        his home planet of Tatooine in
        an attempt to rescue his
        friend Han Solo from the 
        clutches of the evil gangster
        Jabba the Hutt.

        Little does Luke know that the
        GALACTIC EMPIRE has secretly
        begun construction on a new
        armored space station even
        more powerful than the first
        dreaded Death Star.

        When completed, this ultimate
        weapon will spell certain doom
        for the small band of Rebels
        struggling to restore freedom
        to the galaxy...
      CRAWL
    }
  ]
end