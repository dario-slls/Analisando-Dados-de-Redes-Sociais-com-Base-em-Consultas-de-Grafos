MERGE (u:User {id: 1})
SET u.user_at = '@john_doe',
    u.name = 'John Doe',
    u.birthdate = date('2001-01-15');

MERGE (u:User {id: 2})
SET u.user_at = '@_janerolfson_',
    u.name = 'Jane Rolfson',
    u.birthdate = date('2000-02-28');

MERGE (u:User {id: 3})
SET u.user_at = '@bob_smith__',
    u.name = 'Bob Smith',
    u.birthdate = date('2003-08-13');

MERGE (u:User {id: 4})
SET u.user_at = '@iamalicej',
    u.name = 'Alice Johnson',
    u.birthdate = date('1998-04-16');

MERGE (u:User {id: 5})
SET u.user_at = '@charlie_http',
    u.name = 'Charlie Brown',
    u.birthdate = date('2007-05-23');