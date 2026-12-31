SELECT
    customer_number
FROM (
    SELECT
        o.customer_number,
        COUNT(*) AS cnt
    FROM Orders o
    GROUP BY o.customer_number
    ORDER BY cnt DESC
) AS tmp
LIMIT 1
