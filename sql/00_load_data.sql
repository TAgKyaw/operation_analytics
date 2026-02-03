-- ==========================================
-- 00_load_data.sql
-- Purpose: Setup the environment and load the CSV data.
-- ==========================================

-- Create the table from the CSV file automatically
-- This assumes the command is run from the project root.

-- command to connect to database
-- duckdb database/ops.db
.open 'database/ops.db'

CREATE TABLE IF NOT EXISTS service_requests AS 
SELECT * FROM read_csv_auto('data/service_requests.csv');

-- Verify the table creation
DESCRIBE service_requests;
