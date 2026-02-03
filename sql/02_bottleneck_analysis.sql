-- ==========================================
-- 02_bottleneck_analysis.sql
-- Purpose: Calculate average time spent in each step to identify bottlenecks.
-- steps: Created -> Reviewed -> Approved -> Completed
-- ==========================================

SELECT 
    -- Review Time: Created to Reviewed
    AVG(DATE_DIFF('hour', created_at, reviewed_at)) AS avg_review_time_hours,
    
    -- Approval Time: Reviewed to Approved
    AVG(DATE_DIFF('hour', reviewed_at, approved_at)) AS avg_approval_time_hours,
    
    -- Completion Time: Approved to Completed
    AVG(DATE_DIFF('hour', approved_at, completed_at)) AS avg_completion_time_hours,
    
    -- Total Cycle Time
    AVG(DATE_DIFF('hour', created_at, completed_at)) AS avg_total_cycle_time_hours
FROM service_requests 
WHERE completed_at IS NOT NULL;
