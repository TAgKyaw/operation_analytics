# 📊 Operations Analytics: Service Request Insights

This project provides a comprehensive analysis of service request operations, focusing on identifying bottlenecks, assessing SLA compliance, and identifying systemic failures in the workflow.

---

## 🚀 Project Overview

The core objective of this project is to transform raw service request data into actionable insights. By analyzing the lifecycle of requests—from creation to completion—we pinpoint exactly where delays occur and how to optimize departmental performance.

### Key Objectives:
- **Identify Bottlenecks**: Pinpoint which process steps (Review, Approval, or Completion) are the primary sources of delay.
- **SLA Breach Tracking**: Measure the 72-hour Service Level Agreement (SLA) performance across all departments.
- **Priority Triage**: Verify if "High" priority requests are actually being fast-tracked.
- **Strategic Simulation**: Project the impact of reducing administrative delays (like approval times) on total cycle time.

---

## 📂 Directory Structure

```text
Operations_analytics/
├── 📁 data/              # Contains the raw service_requests.csv file.
├── 📁 database/          # Local DuckDB instance used for analytical queries.
├── 📁 images/            # Visualizations generated from the analysis.
├── 📁 notebooks/         # Contains the Jupyter Notebook analysis.
├── 📁 sql/               # Suite of 9 SQL scripts for modular data cleaning and analysis.
├── 📄 analytics_report.md# The primary findings and detailed insights report.
└── 📄 README.md          # Project documentation (this file).
```

---

## 🛠️ Getting Started

The analysis is primarily driven by a modular SQL engine. To recreate the findings:

1.  **Data Loading**: Use `00_load_data.sql` to import `data/service_requests.csv` into the local database.
2.  **Cleaning**: Run `00_clean_data.sql` to standardize timestamps and handle invalid entries.
3.  **Analysis**: Execute scripts `02_bottleneck_analysis.sql` through `07_simulation.sql` to generate specific operational metrics.

---

## 📈 Results & Key Files

### 📑 [Analytics Report](analytics_report.md)
The central deliverable of this project. It contains a deep dive into:
- **The Completion Bottleneck**: Why this 116h step is the primary issue.
- **The Priority Paradox**: Why high-priority requests are currently slower than low-priority ones.
- **Strategic Recommendations**: Actionable steps for the Ops and Sales teams.

### 📓 [Notebooks](notebooks/)
For the full interactive analysis, including detailed data exploration and Python-based visualizations, refer to the Jupyter notebook in this directory.

### 🖼️ [Visualizations](images/)
Navigate to the `images/` directory to see the data-driven plots, including:
- **`step_times.png`**: Visual breakdown of the bottleneck.
- **`sla_breach_by_dept.png`**: Comparative view of SLA failures.
- **`variability_by_dept.png`**: Box plots showing process consistency.

---

## 💡 Key Clinical Findings

> [!IMPORTANT]
> **Systemic SLA Failure**: Over **96%** of all requests breach the 72-hour SLA. Re-engineering of the "Completion" phase is mandatory.

> [!TIP]
> **Optimization Potential**: A **30% reduction** in approval time results in a **~5.2% improvement** in total customer wait time.
