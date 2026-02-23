MERGE (t:Tag {id: 1})
SET t.name = '#movielovers',
    t.description = 'A tag for movie lovers';

MERGE (t:Tag {id: 2})
SET t.name = '#taylorlovers',
    t.description = 'A tag for Taylor Swift fans';

MERGE (t:Tag {id: 3})
SET t.name = '#new',
    t.description = 'A tag for new releases';

MERGE (t:Tag {id: 4})
SET t.name = '#annihilation',
    t.description = 'A tag for the movie Annihilation';

MERGE (t:Tag {id: 5})
SET t.name = '#thedevilwearsprada',
    t.description = 'A tag for the movie The Devil Wears Prada';

MERGE (t:Tag {id: 6})
SET t.name = '#folklore',
    t.description = "A tag for Taylor Swift's album Folklore";

MERGE (t:Tag {id: 7})
SET t.name = '#fashion',
    t.description = 'A tag for fashion lovers';

MERGE (t:Tag {id: 8})
SET t.name = '#onebattleafteranother',
    t.description = 'A tag for the movie One Battle After Another';