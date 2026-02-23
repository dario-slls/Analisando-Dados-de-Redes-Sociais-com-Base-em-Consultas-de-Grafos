UNWIND [
    {postId: 1, hashtagIds: [2, 3, 6]},
    {postId: 2, hashtagIds: [1, 5, 7]},
    {postId: 3, hashtagIds: [1, 3, 8]},
    {postId: 4, hashtagIds: [1, 4]}
] AS hashtag

MATCH (p:Post {id: hashtag.postId})
UNWIND hashtag.hashtagIds AS hashtagId
MATCH (t:Tag {id: hashtagId})
MERGE (p)-[:HASHTAG]->(t)