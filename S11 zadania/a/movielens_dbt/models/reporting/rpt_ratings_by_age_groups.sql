SELECT
    COALESCE(u.age_group, 'unknown') AS age_group,
    COUNT(*) AS rating_count,
    COUNT(DISTINCT u.user_id) AS user_count,
    ROUND(AVG(r.rating), 2) AS avg_rating
FROM {{ ref('fact_rating') }} r
JOIN {{ ref('dim_user') }} u ON u.user_id = r.user_id
GROUP BY COALESCE(u.age_group, 'unknown')
ORDER BY avg_rating DESC