SELECT films.title, characters.name, COUNT(DISTINCT scenes.id) AS no_of_scenes
FROM scenes
INNER JOIN scene_events
ON scenes.id = scene_events.scene_id
INNER JOIN characters
ON scene_events.character_id = characters.id
INNER JOIN films
ON scenes.film_id = films.id
WHERE scene_events.character_id NOT NULL
AND characters.active = true
GROUP BY scenes.film_id, scene_events.character_id
