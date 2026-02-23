// user to users relationships
UNWIND [
    {userId: 1, UserIds: [2, 3]},
    {userId: 2, UserIds: [3]},
    {userId: 3, UserIds: [1]},
    {userId: 4, UserIds: [1, 2, 3]},
    {userId: 5, UserIds: [4]}
] AS follows

MATCH (u1:User {id: follows.userId})
UNWIND follows.UserIds AS UserId
MATCH (u2:User {id: UserId})
MERGE (u1)-[:FOLLOWS]->(u2);

// artist to artists relationships
UNWIND [
    {artistId: 1, ArtistIds: [5, 8]},
    {artistId: 2, ArtistIds: [6]},
    {artistId: 3, ArtistIds: [1, 5]},
    {artistId: 4, ArtistIds: [6, 7]},
    {artistId: 5, ArtistIds: [1, 2, 8]},
    {artistId: 6, ArtistIds: [2, 4]},
    {artistId: 7, ArtistIds: [3, 4]},
    {artistId: 8, ArtistIds: [1, 3, 4, 7]}
] AS follows

MATCH (a1:Artist {id: follows.artistId})
UNWIND follows.ArtistIds AS ArtistId
MATCH (a2:Artist {id: ArtistId})
MERGE (a1)-[:FOLLOWS]->(a2);

    // user to artists relationships
UNWIND [
    {userId: 1, ArtistIds: [1, 2, 5]},
    {userId: 2, ArtistIds: [3, 4]},
    {userId: 3, ArtistIds: [1, 6]},
    {userId: 4, ArtistIds: [2, 7]},
    {userId: 5, ArtistIds: [4, 8]}
] AS follows

MATCH (u:User {id: follows.userId})
UNWIND follows.ArtistIds AS ArtistId
MATCH (a:Artist {id: ArtistId})
MERGE (u)-[:FOLLOWS]->(a);