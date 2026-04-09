#total revenue
SELECT sales_channel, SUM(amount) AS revenue
FROM clinic_sales
GROUP BY sales_channel;

#top 10 customers

SELECT uid, SUM(amount) AS total_spent
FROM clinic_sales
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

#month wise revenue, expense, profit , status (profitable / not-profitable) for a given year.

SELECT 
    MONTH(cs.datetime) AS month,
    SUM(cs.amount) AS revenue,
    SUM(e.amount) AS expense,
    SUM(cs.amount) - SUM(e.amount) AS profit
FROM clinic_sales cs
JOIN expenses e ON cs.cid = e.cid
GROUP BY MONTH(cs.datetime);

#Most profitable clinic per city
SELECT *
FROM (
    SELECT 
        c.city,
        cs.cid,
        SUM(cs.amount) - SUM(e.amount) AS profit,
        RANK() OVER (
            PARTITION BY c.city 
            ORDER BY (SUM(cs.amount) - SUM(e.amount)) DESC
        ) AS rnk
    FROM clinic_sales cs
    JOIN expenses e ON cs.cid = e.cid
    JOIN clinics c ON cs.cid = c.cid
    WHERE MONTH(cs.datetime) = 10   -- change month if needed
    GROUP BY c.city, cs.cid
) t
WHERE rnk = 1;

#Second least profitable clinic per state
SELECT *
FROM (
    SELECT 
        c.state,
        cs.cid,
        SUM(cs.amount) - SUM(e.amount) AS profit,
        DENSE_RANK() OVER (
            PARTITION BY c.state 
            ORDER BY (SUM(cs.amount) - SUM(e.amount)) ASC
        ) AS rnk
    FROM clinic_sales cs
    JOIN expenses e ON cs.cid = e.cid
    JOIN clinics c ON cs.cid = c.cid
    WHERE MONTH(cs.datetime) = 10   -- change month
    GROUP BY c.state, cs.cid
) t
WHERE rnk = 2;