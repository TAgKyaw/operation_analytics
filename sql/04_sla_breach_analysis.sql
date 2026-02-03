-- ==========================================
-- 04_sla_breach_analysis.sql
-- Purpose: Calculate % of requests that exceed the 72-hour Service Level Agreement (SLA).
-- ==========================================

SELECT 
    department,
    COUNT(*) AS total_completed,
    
    -- Count Breaches (> 72 Hours)
    SUM(CASE 
        WHEN DATE_DIFF('hour', created_at, completed_at) > 72 THEN 1 
        ELSE 0 
    END) AS sla_breaches,
    
    -- Calculate Percentage
    (SUM(CASE 
        WHEN DATE_DIFF('hour', created_at, completed_at) > 72 THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*)) AS breach_percentage

FROM service_requests 
WHERE completed_at IS NOT NULL
GROUP BY department 
ORDER BY breach_percentage DESC;
