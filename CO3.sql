SELECT
    b.id AS BookID,
    b.title AS Title,
    COUNT(l.id) AS ActiveLoans
FROM books b
LEFT JOIN loans l
    ON b.id = l.book_id
    AND l.returned_at IS NULL
GROUP BY
    b.id,
    b.title
ORDER BY
    b.id ASC;