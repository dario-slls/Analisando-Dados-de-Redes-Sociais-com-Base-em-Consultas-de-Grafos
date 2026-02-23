UNWIND [
    {userId: 1, postIds: [1, 2]},
    {userId: 2, postIds: [3]},
    {userId: 3, postIds: [4]},
    {userId: 4, postIds: [1, 3]},
    {userId: 5, postIds: [2, 4]}
] AS liked

MATCH (u:User {id: liked.userId})
UNWIND liked.postIds AS postId
MATCH (p:Post {id: postId})
MERGE (u)-[:LIKED]->(p)