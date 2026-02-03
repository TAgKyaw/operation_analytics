-- ==========================================
-- 01_eda_and_sanity.sql
-- Purpose: Basic Explanatory Data Analysis and Sanity Checks.
-- We check row counts and missing values (completed_at).
-- ==========================================

-- 1. Sanity Check: Total rows vs Completed rows
SELECT 
    COUNT(*) AS total_rows, 
    COUNT(completed_at) AS completed_requests,
    COUNT(*) - COUNT(completed_at) AS pending_requests
FROM service_requests;

-- 2. Distribution of Status
SELECT 
    status, 
    COUNT(*) as count 
FROM service_requests 
GROUP BY status;

-- 3. Cycle Time Distribution (Frequency Binning)
-- Bins of 24 hours to see the spread of completion times
SELECT 
    FLOOR(DATE_DIFF('hour', created_at, completed_at) / 24) * 24 AS bin_start_hours,
    COUNT(*) AS frequency
FROM service_requests 
WHERE completed_at IS NOT NULL
GROUP BY bin_start_hours
ORDER BY bin_start_hours;
