MATCH (t:Tag)
OPTIONAL MATCH (u:User)-[:INTERESTED_IN]->(t)

WITH t, count(DISTINCT u) AS usersCount

RETURN
  t.id AS tagId,
  t.name AS hashtag,
  usersCount AS popularity
ORDER BY popularity DESC;