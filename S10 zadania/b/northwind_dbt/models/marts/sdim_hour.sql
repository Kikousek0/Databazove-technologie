SELECT
    h AS idsdim_hour,
    h AS hour,
    CASE
        WHEN h = 0 THEN 12
        WHEN h > 12 THEN h - 12
        ELSE h
    END AS hour_12,
    CASE
        WHEN h < 12 THEN 'AM'
        ELSE 'PM'
    END AS am_pm
FROM GENERATE_SERIES(0, 23) AS h