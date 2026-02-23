MERGE (a:Artist {id: 1})
SET a.artist_at = '@taylorswift',
    a.name = 'Taylor Swift',
    a.career = 'Singer-songwriter';

MERGE (a:Artist {id: 2})
SET a.artist_at = '@theweeknd',
    a.name = 'Abel',
    a.career = 'Singer-songwriter';

MERGE (a:Artist {id: 3})
SET a.artist_at = '@annehathaway',
    a.name = 'Anne Hathaway',
    a.career = 'Actress';

MERGE (a:Artist {id: 4})
SET a.artist_at = '@leonardodicaprio',
    a.name = 'Leonardo DiCaprio',
    a.career = 'Actor';

MERGE (a:Artist {id: 5})
SET a.artist_at = '@sabrinacarpenter',
    a.name = 'Sabrina Carpenter',
    a.career = 'Singer-songwriter and actress';

MERGE (a:Artist {id: 6})
SET a.artist_at = '@lilbieber',
    a.name = 'Justin Bieber',
    a.career = 'Singer-songwriter';

MERGE (a:Artist {id: 7})
SET a.artist_at = '@natalieportman',
    a.name = 'Natalie Portman',
    a.career = 'Actress';

MERGE (a:Artist {id: 8})
SET a.artist_at = '@ana_d_armas',
    a.name = 'ANA DE ARMAS',
    a.career = 'Actress';