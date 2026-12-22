-- Original SQLite demonstration using fictional books.
WITH books(id, title, catalog_code) AS (
  VALUES (1,'The Glass Orchard','00017'), (2,'Maps of Rain','00042')
),
authors(book_id, author) AS (
  VALUES (1,'Aster'), (1,'Rowan'), (2,'Linden')
),
subjects(book_id, subject) AS (
  VALUES (1,'Nature'), (1,'Art'), (1,'Art')
),
by_author AS (
  SELECT book_id, group_concat(author, ', ') AS names
  FROM (SELECT DISTINCT book_id, author FROM authors ORDER BY book_id, author)
  GROUP BY book_id
),
by_subject AS (
  SELECT book_id, group_concat(subject, ', ') AS topics
  FROM (SELECT DISTINCT book_id, subject FROM subjects ORDER BY book_id, subject)
  GROUP BY book_id
)
SELECT b.title, b.catalog_code, a.names AS authors, s.topics AS subjects
FROM books b
LEFT JOIN by_author a ON a.book_id=b.id
LEFT JOIN by_subject s ON s.book_id=b.id
ORDER BY b.id;
