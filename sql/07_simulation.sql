-- ==========================================
-- 07_simulation.sql
-- Purpose: Strategic Simulation.
-- Hypothesis: "If we reduce Approval Time by 30%, what is the impact on Total Cycle Time?"
-- ==========================================

WITH calculated_times AS (
    SELECT 
        DATE_DIFF('hour', created_at, reviewed_at) AS review_time,
        DATE_DIFF('hour', reviewed_at, approved_at) AS approval_time,
        DATE_DIFF('hour', approved_at, completed_at) AS completion_time,
        DATE_DIFF('hour', created_at, completed_at) AS total_cycle_time
    FROM service_requests 
    WHERE completed_at IS NOT NULL
)
SELECT 
    -- Current State
    AVG(total_cycle_time) AS current_avg_cycle_time,
    
    -- Simulated State (Approval Time * 0.7)
    AVG(review_time + (approval_time * 0.7) + completion_time) AS simulated_avg_cycle_time,
    
    -- Improvement Percentage
    (1 - (AVG(review_time + (approval_time * 0.7) + completion_time) / AVG(total_cycle_time))) * 100 AS improvement_percentage
FROM calculated_times;
