MATCH (u1:User)
OPTIONAL MATCH (u1)-[:FOLLOWS]->(f:User)
WITH u1, collect(DISTINCT f) AS following

// find users via common follows
OPTIONAL MATCH (u1)-[:FOLLOWS]->(:User)-[:FOLLOWS]->(candidate:User)
WHERE NOT candidate IN following
  AND candidate <> u1

WITH
  u1,
  following,
  collect(DISTINCT candidate) AS recommendations

RETURN
  u1.user_at AS user,
  [f IN following | f.user_at] AS userFollowers,
  size(following) AS numberOfFollowers,
  [r IN recommendations | r.user_at] AS mustBeFriends
ORDER BY user;