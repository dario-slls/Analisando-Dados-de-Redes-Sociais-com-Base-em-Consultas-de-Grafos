UNWIND [
    {userId: 1, tagIds: [1, 2, 8]},
    {userId: 2, tagIds: [1, 4, 6]},
    {userId: 3, tagIds: [2, 5]},
    {userId: 4, tagIds: [5, 7]},
    {userId: 5, tagIds: [3, 4]}
] AS interest

MATCH (u:User {id: interest.userId})
UNWIND interest.tagIds AS tagId
MATCH (t:Tag {id: tagId})
MERGE (u)-[:INTERESTED_IN]->(t);