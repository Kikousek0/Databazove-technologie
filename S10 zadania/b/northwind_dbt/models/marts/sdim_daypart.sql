SELECT *
FROM (
    VALUES
        (1, 'Night'),
        (2, 'Morning'),
        (3, 'Afternoon'),
        (4, 'Evening')
) AS t(idsdim_daypart, part_of_the_day)