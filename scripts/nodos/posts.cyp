MERGE (p:Post {id: 1})
SET p.posted_by = '@taylorswift',
    p.content = 'Just released my new album! So excited for you all to hear it.',
    p.posted_at = datetime('2020-07-24T10:00:00'),
    p.hashtags = ['#taylorlovers', '#folklore', '#new'];

MERGE (p:Post {id: 2})
SET p.posted_by = '@annehathaway',
    p.content = '#thedevilwearsprada is such a classic! Who else loves it?',
    p.posted_at = datetime('2015-05-15T14:30:00'),
    p.hashtags = ['#thedevilwearsprada', '#movielovers', '#fashion'];

MERGE (p:Post {id: 3})
SET p.posted_by = '@leonardodicaprio',
    p.content = 'No fear. #onebattleafteranother only in theaters September 26.',
    p.posted_at = datetime('2025-07-24T09:00:00'),
    p.hashtags = ['#onebattleafteranother', '#new', '#movielovers'];

MERGE (p:Post {id: 4})
SET p.posted_by = '@natalieportman',
    p.content = '#annihilation, the most mind-blowing movie of the year.',
    p.posted_at = datetime('2018-11-01T12:00:00'),
    p.hashtags = ['#annihilation', '#movielovers'];