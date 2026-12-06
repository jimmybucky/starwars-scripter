SELECT films.title, characters.name, 
	COUNT(DISTINCT scene_events.scene_id) AS scene_count
FROM scene_events
INNER JOIN scenes
ON scenes.id = scene_events.scene_id
INNER JOIN films
ON films.id = scenes.film_id
INNER JOIN characters
ON scene_events.character_id = characters.id
WHERE scene_events.character_id != 28
AND characters.active = true
-- AND scenes.film_id = 2
AND scene_events.scene_id IN (
	SELECT scenes.id
	FROM scenes
	INNER JOIN scene_events
	ON scenes.id = scene_events.scene_id
	WHERE scene_events.character_id = 28
	GROUP BY scenes.id
)
GROUP BY scenes.film_id, scene_events.character_id 
ORDER BY scenes.film_id, scenes.id

