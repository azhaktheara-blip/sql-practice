SET search_path TO farmer_pipeline, public;

-- Keep the latest observation ID per business key; ties are deterministic.
WITH ranked AS (
    SELECT po.*,
           ROW_NUMBER() OVER (
               PARTITION BY farmer_id, product_id, observation_date, market_name
               ORDER BY observation_id DESC
           ) AS row_num
    FROM price_observations AS po
), deduplicated AS (
    SELECT * FROM ranked WHERE row_num = 1
)
SELECT f.province, p.product_name, p.unit, d.observation_date,
       d.market_name, d.price_per_unit, d.currency
FROM deduplicated AS d
JOIN farmers AS f USING (farmer_id)
JOIN products AS p USING (product_id)
ORDER BY d.observation_date, f.province, p.product_name;

-- Daily mean price by product. This is a simple descriptive measure, not a market benchmark.
SELECT p.product_name, po.observation_date, po.currency,
       ROUND(AVG(po.price_per_unit), 4) AS mean_observed_price,
       COUNT(*) AS raw_observations
FROM price_observations AS po
JOIN products AS p USING (product_id)
GROUP BY p.product_name, po.observation_date, po.currency
ORDER BY po.observation_date, p.product_name;
