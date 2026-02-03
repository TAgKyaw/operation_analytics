# Operations Analytics: Detailed Breakdown & Insights

This report provides an understandable breakdown of each analysis performed on the service request operations data, along with the key insights discovered.

---

## 1. Process Bottleneck Analysis
**Analysis Goal:** Identify which stage of the service request lifecycle (Review, Approval, or Completion) consumes the most time.

### Insights:
- **The "Completion" Step is the Primary Bottleneck:** It takes an average of **116.33 hours**, which is nearly double the time of the "Review" step (60.27 hours).
- **Process Imbalance:** The actual work (Completion) takes significantly longer than the administrative overhead (Review/Approval), suggesting either a lack of resources in the execution teams or highly complex manual tasks.

![Process Step Times](images/step_times.png)

---

## 2. Departmental Performance & Volume
**Analysis Goal:** Determine if certain departments are overwhelmed by request volume or if their processes are inherently slower.

### Insights:
- **Operations (Ops) is the Slowest:** Despite having similar volume to other departments, Ops has the highest average cycle time (**219.37 hours**).
- **High Volume in Sales:** Sales handles the largest volume of requests but remains significantly slower than IT.
- **Efficiency Gap:** IT is the most efficient department (**208.02 hours average**), providing a potential internal benchmark for process improvement.

![Dept Volume vs Cycle Time](images/dept_volume_cycle_time.png)

---

## 3. The "Priority Paradox"
**Analysis Goal:** Verify if the triage system works—specifically, whether "High" priority requests are handled faster than "Low" priority ones.

### Insights:
- **Negative Correlation:** Paradoxically, **High Priority requests are the slowest** (217.13 hours), while Low Priority requests are the fastest (207.81 hours).
- **Triage Failure:** This suggests that the "High Priority" label is either being overused (diluting its impact) or that these requests are inherently more complex and the system isn't providing the necessary "fast-track" resources to compensate.

![Cycle Time by Priority](images/priority_cycle_time.png)

---

## 4. Systemic SLA Compliance
**Analysis Goal:** Measure the percentage of requests that fail to meet the 72-hour Service Level Agreement (SLA) target.

### Insights:
- **Universal Failure:** Over **96% of all requests breach the SLA** across every single department.
- **Critical Outlier:** In the Sales department, the breach rate reaches **98.17%**.
- **Conclusion:** The current 72-hour target is unrealistic for the existing process. Either the target needs to be redefined or the process requires a fundamental re-engineering.

![SLA Breach by Dept](images/sla_breach_by_dept.png)

---

## 5. Process Variability & Consistency
**Analysis Goal:** Measure the "predictability" of service times by looking at the standard deviation and spread of cycle times.

### Insights:
- **Marketing is Most Unpredictable:** Marketing has the highest variability (Standard Deviation: **83.01**), meaning customers in this department face the most uncertainty regarding when their request will be finished.
- **Extreme Latency:** The 90th percentile (P90) across all departments exceeds **313 hours**, meaning 10% of users are waiting nearly two full weeks for completion.

![Variability by Dept](images/variability_by_dept.png)

---

## 6. Request Type Complexity
**Analysis Goal:** Identify which categories of requests are driving the overall slowness.

### Insights:
- **"Approval" and "Support" are the heaviest:** These request types average over **214 hours**, with P90 values reaching **325 hours**.
- **Homogeneous Latency:** There is very little difference between "Access" requests (the fastest) and "Approval" requests (the slowest). This indicates a systemic drag that affects all types of work equally.

![Complexity by Type](images/complexity_by_type.png)

---

## 7. Strategic Simulation: The Path Forward
**Analysis Goal:** Simulate the impact of a targeted process improvement.

### Hypothesis:
*"If we reduce the 'Approval Time' by 30% through automation or policy changes, what is the impact on the total customer wait time?"*

### Results:
- **Projected Improvement: 5.19%**
- **Insight:** While the "Completion" step is the biggest individual bucket of time, tackling "Approval" (an administrative step) yielded a noticeable 5% system-wide improvement. This suggests that a combination of administrative automation and resource re-allocation to the "Completion" phase is required for a double-digit impact.
