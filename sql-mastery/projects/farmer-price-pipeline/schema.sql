-- Run from the repository root. Source CSV records are simulated.
CREATE SCHEMA IF NOT EXISTS farmer_pipeline;
SET search_path TO farmer_pipeline, public;

DROP TABLE IF EXISTS price_observations, products, farmers CASCADE;
CREATE TABLE farmers (
    farmer_id INTEGER PRIMARY KEY,
    farmer_name TEXT NOT NULL,
    province TEXT NOT NULL
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL UNIQUE,
    unit TEXT NOT NULL
);
CREATE TABLE price_observations (
    observation_id INTEGER PRIMARY KEY,
    farmer_id INTEGER NOT NULL REFERENCES farmers,
    product_id INTEGER NOT NULL REFERENCES products,
    observation_date DATE NOT NULL,
    market_name TEXT NOT NULL,
    price_per_unit NUMERIC(12,4) NOT NULL CHECK (price_per_unit >= 0),
    currency CHAR(3) NOT NULL,
    UNIQUE (farmer_id, product_id, observation_date, market_name, observation_id)
);

\copy farmers FROM 'sql-mastery/datasets/farmers/farmers.csv' WITH (FORMAT csv, HEADER true)
\copy products FROM 'sql-mastery/datasets/farmers/products.csv' WITH (FORMAT csv, HEADER true)
\copy price_observations FROM 'sql-mastery/datasets/farmers/price_observations.csv' WITH (FORMAT csv, HEADER true)
