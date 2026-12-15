-- SQL Module 01: simulated farmer records
CREATE TABLE IF NOT EXISTS week01_farmers (
    farmer_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    province TEXT NOT NULL
);

TRUNCATE TABLE week01_farmers;

INSERT INTO week01_farmers (farmer_id, full_name, province)
VALUES
    (1, 'Sokha', 'Siem Reap'),
    (2, 'Dara', 'Battambang'),
    (3, 'Maly', 'Kampong Cham');

-- Select explicit columns. Without ORDER BY, result order is not guaranteed.
SELECT farmer_id, full_name, province
FROM week01_farmers
ORDER BY farmer_id;
