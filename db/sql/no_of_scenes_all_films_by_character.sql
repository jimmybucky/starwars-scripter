SELECT films.title, COUNT(DISTINCT scenes.id) AS no_of_scenes
FROM films
INNER JOIN scenes
ON films.id = scenes.film_id
LEFT OUTER JOIN scene_events
ON scenes.id = scene_events.scene_id
WHERE scene_events.character_id = 28
GROUP BY films.id

