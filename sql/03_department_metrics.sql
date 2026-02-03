-- ==========================================
-- 03_department_metrics.sql
-- Purpose: Analyze volume and performance (Average & Variability) by Department.
-- This highlights which teams are slower or less consistent.
-- ==========================================

SELECT 
    department,
    -- Volume
    COUNT(*) AS request_volume,
    
    -- Average Performance
    AVG(DATE_DIFF('hour', created_at, completed_at)) AS avg_cycle_time_hours,
    
    -- Variability (Standard Deviation)
    STDDEV_SAMP(DATE_DIFF('hour', created_at, completed_at)) AS std_dev_hours,
    
    -- Consistency (75th and 90th Percentiles)
    QUANTILE_CONT(DATE_DIFF('hour', created_at, completed_at), 0.75) AS p75_hours,
    QUANTILE_CONT(DATE_DIFF('hour', created_at, completed_at), 0.90) AS p90_hours

FROM service_requests 
WHERE completed_at IS NOT NULL
GROUP BY department 
ORDER BY avg_cycle_time_hours DESC;
