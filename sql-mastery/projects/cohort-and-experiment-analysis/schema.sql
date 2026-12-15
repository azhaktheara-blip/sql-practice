-- Run from the repository root. All synthetic users/events are simulated.
CREATE SCHEMA IF NOT EXISTS cohort_lab;
SET search_path TO cohort_lab, public;
DROP TABLE IF EXISTS experiment_events, experiment_assignments CASCADE;

CREATE TABLE experiment_assignments (
    experiment_id TEXT NOT NULL,
    user_id INTEGER NOT NULL,
    assigned_at TIMESTAMP NOT NULL,
    variant TEXT NOT NULL CHECK (variant IN ('control', 'treatment')),
    PRIMARY KEY (experiment_id, user_id)
);
CREATE TABLE experiment_events (
    event_id INTEGER PRIMARY KEY,
    experiment_id TEXT NOT NULL,
    user_id INTEGER NOT NULL,
    event_at TIMESTAMP NOT NULL,
    event_name TEXT NOT NULL,
    FOREIGN KEY (experiment_id, user_id)
      REFERENCES experiment_assignments (experiment_id, user_id)
);

\copy experiment_assignments FROM 'sql-mastery/datasets/experiments/experiment_assignments.csv' WITH (FORMAT csv, HEADER true)
\copy experiment_events FROM 'sql-mastery/datasets/experiments/experiment_events.csv' WITH (FORMAT csv, HEADER true)
