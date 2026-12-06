SELECT scenes.number, scenes.ext, scenes.title
FROM scenes
INNER JOIN scene_events
ON scenes.id = scene_events.scene_id
WHERE scenes.movie_id = 1
AND scene_events.character_id = 28
GROUP BY scenes.id