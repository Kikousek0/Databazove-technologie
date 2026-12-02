SELECT
    r.ratings_id AS rating_id,
    u.user_id,
    m.movie_id,
    d.date_id,
    t.time_id,
    r.rating,
    r.rated_at
FROM {{ ref('stg_ratings') }} r
LEFT JOIN {{ ref('dim_user') }} u ON u.user_id = r.ratings_user_id
LEFT JOIN {{ ref('dim_movie') }} m ON m.movie_id = r.ratings_movie_id
LEFT JOIN {{ ref('dim_date') }} d ON d.full_date = DATE(r.rated_at)
LEFT JOIN {{ ref('dim_time') }} t ON t.full_time = DATE_TRUNC('second', r.rated_at)::TIME