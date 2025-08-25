WITH credits AS (
    SELECT   
        age,
        CASE 
            WHEN y = 'yes' THEN 1
            ELSE 0
        END AS credit 
    FROM {{ ref('bank') }}
)

SELECT 
    b.age AS age,
    c.credit AS credit,
    CAST(b.balance AS INTEGER) AS balance
FROM {{ ref('bank') }} b
JOIN credits c
    ON b.age = c.age
