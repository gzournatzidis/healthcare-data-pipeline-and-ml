WITH segments AS (
    SELECT region, smoker, COUNT(*) AS records,
           AVG(charges) AS mean_charge
    FROM insurance
    GROUP BY region, smoker
)
SELECT region, smoker, records, ROUND(mean_charge, 2) AS mean_usd,
       RANK() OVER (PARTITION BY smoker ORDER BY mean_charge DESC) AS regional_rank
FROM segments
ORDER BY smoker, regional_rank, region;
