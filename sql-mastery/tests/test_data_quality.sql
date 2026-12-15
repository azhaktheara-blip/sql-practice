-- Run after loading all three project schemas. Raise an error on failed checks.
DO $$
BEGIN
    IF (SELECT COUNT(*) FROM hotel_analytics.properties) <> 2 THEN
        RAISE EXCEPTION 'Hotel dataset: expected 2 properties';
    END IF;
    IF EXISTS (
        SELECT 1 FROM hotel_analytics.bookings
        WHERE check_out <= check_in OR status NOT IN ('checked_out', 'cancelled', 'no_show')
    ) THEN
        RAISE EXCEPTION 'Hotel dataset: invalid date interval or booking status';
    END IF;
    IF EXISTS (
        SELECT 1 FROM hotel_analytics.bookings b
        LEFT JOIN hotel_analytics.properties p USING (property_id)
        WHERE p.property_id IS NULL
    ) THEN
        RAISE EXCEPTION 'Hotel dataset: booking references a missing property';
    END IF;
    IF (SELECT COUNT(*) FROM farmer_pipeline.price_observations) <> 6 THEN
        RAISE EXCEPTION 'Farmer dataset: expected 6 raw observations';
    END IF;
    IF EXISTS (SELECT 1 FROM farmer_pipeline.price_observations WHERE price_per_unit < 0) THEN
        RAISE EXCEPTION 'Farmer dataset: negative price';
    END IF;
    IF (SELECT COUNT(*) FROM cohort_lab.experiment_assignments) <> 8 THEN
        RAISE EXCEPTION 'Experiment dataset: expected 8 assigned users';
    END IF;
    IF EXISTS (
        SELECT 1 FROM cohort_lab.experiment_assignments
        WHERE variant NOT IN ('control', 'treatment')
    ) THEN
        RAISE EXCEPTION 'Experiment dataset: invalid variant';
    END IF;
    RAISE NOTICE 'All SQL Mastery data-quality checks passed.';
END $$;
