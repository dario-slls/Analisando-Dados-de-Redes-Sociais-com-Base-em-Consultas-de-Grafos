MATCH (a:Artist)
OPTIONAL MATCH (u:User)-[:FOLLOWS]->(a)

WITH a, count(DISTINCT u) AS followersCount

RETURN
  a.id AS artistId,
  a.artist_at AS artistAt,
  a.name AS artistName,
  followersCount AS popularity
ORDER BY popularity DESC;