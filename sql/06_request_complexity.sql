-- ==========================================
-- 06_request_complexity.sql
-- Purpose: Compare cycle times by Request Type to see which are inherently more complex/slow.
-- ==========================================

SELECT 
    request_type,
    COUNT(*) AS count,
    
    -- Average Time
    AVG(DATE_DIFF('hour', created_at, completed_at)) AS avg_cycle_time,
    
    -- Tail Risk (P90)
    QUANTILE_CONT(DATE_DIFF('hour', created_at, completed_at), 0.90) AS p90_cycle_time

FROM service_requests 
WHERE completed_at IS NOT NULL
GROUP BY request_type 
ORDER BY avg_cycle_time DESC;
