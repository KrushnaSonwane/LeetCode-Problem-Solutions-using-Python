SELECT
    id,
    CASE
        WHEN p_id IS NULL THEN "Root"
        WHEN id IN(
            SELECT 
                a.p_id
            FROM Tree a
        ) THEN "Inner"
        ELSE "Leaf"
    END AS type
FROM Tree