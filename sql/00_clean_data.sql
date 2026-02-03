-- ==========================================
-- 00_clean_data.sql
-- Purpose: Clean raw data by casting timestamps and removing invalid rows.
-- Inputs: service_requests (raw)
-- Outputs: service_requests_clean
-- ==========================================

-- Standardize Types and Handle Errors by using TRY_CAST (returns NULL if fails)
.open 'database/ops.db'
CREATE TABLE service_requests_clean AS 
SELECT 
    request_id,
    department,
    request_type,
    priority,
    status,
    TRY_CAST(created_at AS TIMESTAMP) AS created_at,
    TRY_CAST(reviewed_at AS TIMESTAMP) AS reviewed_at,
    TRY_CAST(approved_at AS TIMESTAMP) AS approved_at,
    TRY_CAST(completed_at AS TIMESTAMP) AS completed_at
FROM service_requests
-- Filter out rows that have no valid start time
WHERE TRY_CAST(created_at AS TIMESTAMP) IS NOT NULL;

-- Verification
SELECT 
    COUNT(*) AS clean_row_count,
    (SELECT COUNT(*) FROM service_requests) AS original_row_count
FROM service_requests_clean;
