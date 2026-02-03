-- ==========================================
-- 05_priority_check.sql
-- Purpose: Verify if 'High' priority requests are actually handled faster than 'Low'.
-- ==========================================

SELECT 
    priority,
    COUNT(*) AS request_count,
    AVG(DATE_DIFF('hour', created_at, completed_at)) AS avg_cycle_time_hours,
    MIN(DATE_DIFF('hour', created_at, completed_at)) AS min_hours,
    MAX(DATE_DIFF('hour', created_at, completed_at)) AS max_hours
FROM service_requests 
WHERE completed_at IS NOT NULL
GROUP BY priority 
ORDER BY avg_cycle_time_hours DESC;
