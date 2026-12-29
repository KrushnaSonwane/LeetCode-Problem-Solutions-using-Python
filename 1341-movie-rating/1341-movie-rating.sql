# Write your MySQL query statement below
WITH first AS (
    SELECT
        u.name AS results,
        COUNT(*) as cnt
    FROM Users u
    JOIN MovieRating m
    ON u.user_id = m.user_id
    GROUP BY u.user_id
    ORDER BY cnt DESC, u.name ASC
    LIMIT 1
),
second AS(
    SELECT
        m.title as results,
        AVG(mr.rating) AS RAVG
    FROM Movies m
    JOIN MovieRating mr
    ON m.movie_id = mr.movie_id
    WHERE YEAR(mr.created_at) = 2020 AND MONTH(mr.created_at) = 2
    GROUP BY m.movie_id
    ORDER BY RAVG DESC, results ASC
    LIMIT 1
)

SELECT
    results
FROM first

UNION ALL

SELECT 
    results
FROM second