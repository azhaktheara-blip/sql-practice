-- Filtering and stable ordering using simulated data.
SELECT farmer_id, full_name, province
FROM week01_farmers
WHERE province IN ('Siem Reap', 'Battambang')
ORDER BY province ASC, farmer_id ASC;

-- Predict: how many rows does this return?
SELECT full_name
FROM week01_farmers
WHERE farmer_id >= 2
ORDER BY farmer_id DESC;
