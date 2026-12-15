-- Aggregate farmer counts by province.
SELECT province, COUNT(*) AS farmer_count
FROM week01_farmers
GROUP BY province
ORDER BY farmer_count DESC, province ASC;

-- Introductory LEFT JOIN with small simulated reference tables.
CREATE TABLE IF NOT EXISTS week01_farms (
    farm_id INTEGER PRIMARY KEY,
    farmer_id INTEGER NOT NULL REFERENCES week01_farmers (farmer_id),
    area_hectares NUMERIC(8, 2) NOT NULL CHECK (area_hectares > 0)
);

TRUNCATE TABLE week01_farms;
INSERT INTO week01_farms (farm_id, farmer_id, area_hectares)
VALUES (11, 1, 2.50), (12, 1, 1.25), (13, 2, 4.00);

SELECT f.farmer_id, f.full_name, COUNT(a.farm_id) AS farm_count,
       COALESCE(SUM(a.area_hectares), 0) AS total_hectares
FROM week01_farmers AS f
LEFT JOIN week01_farms AS a ON a.farmer_id = f.farmer_id
GROUP BY f.farmer_id, f.full_name
ORDER BY f.farmer_id;
