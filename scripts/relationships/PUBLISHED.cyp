UNWIND [
    {artistId: 1, postId: 1},
    {artistId: 3, postId: 2},
    {artistId: 4, postId: 3},
    {artistId: 7, postId: 4}
] AS published

MATCH (a:Artist {id: published.artistId})
MATCH (p:Post {id: published.postId})
MERGE (a)-[:PUBLISHED]->(p);