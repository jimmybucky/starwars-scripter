require 'minitest/autorun'

require 'script_films'
require 'generator'

class TestEmpire < Minitest::Test
  # def setup 
  #   @starwars = self.film_script_to_data(STARWARS)
  #   @empire = self.film_script_to_data(EMPIRE)
  #   @jedi = self.film_script_to_data(JEDI)
  # end
  
  def film_script_to_data(film)
    return FilmGenerator::script_to_film(film)
  end

  def test_starwars_has_correct_no_of_scenes
    @film = self.film_script_to_data(ScriptFilms::STARWARS)

    assert_equal 485, @film.no_of_scenes
  end

  def test_empire_has_correct_no_of_scenes
    @film = self.film_script_to_data(ScriptFilms::EMPIRE)

    assert_equal 279, @film.no_of_scenes
  end

  def test_jedi_has_correct_no_of_scenes
    @film = self.film_script_to_data(ScriptFilms::JEDI)

    assert_equal 138, @film.no_of_scenes
  end

  def test_starwars_has_every_scene_added
    @film = self.film_script_to_data(ScriptFilms::STARWARS)

    @film.scenes.each.each_with_index do | scene, index |
      assert_equal (index + 1), scene.number
    end
  end

  def test_empire_has_every_scene_added
    @film = self.film_script_to_data(ScriptFilms::EMPIRE)

    @film.scenes.each.each_with_index do | scene, index |
      assert_equal (index + 1), scene.number
    end
  end

  # known issues in ROTJ script:
  # There is no scene 20
  # There is a scene 44 and 44A
  # Both these issues are the reason the count is correct
  def test_jedi_has_every_scene_added
    @film = self.film_script_to_data(ScriptFilms::JEDI)

    @film.scenes.each.each_with_index do | scene, index |
      next assert_equal (index + 2), scene.number if (index > 18) && (index < 43)
      assert_equal (index + 1), scene.number
    end
  end
end