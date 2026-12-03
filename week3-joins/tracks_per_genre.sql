SELECT g.name AS genre,
       COUNT(t.track_id) AS track_count
FROM genre g
LEFT JOIN track t ON t.genre_id = g.genre_id
GROUP BY g.name
ORDER BY track_count ASC;
