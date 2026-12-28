--convert the result of the query to JSON format
SELECT
    CONCAT(
        '[',
        STRING_AGG(
            CONCAT(
                '{"Category":"',
                COALESCE(social_category, ''),
                '","Total":',
                CAST(Total AS VARCHAR(20)),
                '}'
            ),
            ','
        ),
        ']'
    ) AS JSON_Result
FROM
(
    SELECT
        social_category,
        COUNT(1) AS Total
    FROM uw_registrations_main
    GROUP BY social_category
) AS A;