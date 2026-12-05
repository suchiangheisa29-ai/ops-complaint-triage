# Operations & Medical Device Complaint Triage Analytics

SQL-based operational audit evaluating keyword-rule triage accuracy, SLA breach drivers, and asymmetric rework costs across 600 medical device and SaMD complaint records.

## Repository Contents
- **`01_triage_baseline.sql`** — Baseline portfolio audit measuring rule classification agreement, SLA breach rates, average resolution times, and rework costs across severity tiers.
- **`02_triage_errors_and_devices.sql`** — Misclassification matrix (`true_severity` vs. `keyword_rule_prediction`) and device-level SLA/rework hotspot breakdown.
- **`03_triage_cost_sensitivity.sql`** — Cost-sensitive error analysis comparing under-triaged (false-negative) vs. over-triaged (false-positive) routing outcomes.

## Key Operational Findings
- **Baseline Triage Performance:** Across **600** complaint cases, the existing keyword rule achieves **77.5%** classification agreement, with a **43.0%** overall SLA breach rate and **$635,182.17** in total rework cost.
- **Severity & SLA Bottlenecks:** **High - Malfunction** cases drive the largest share of rework (**$413,763.11** across 177 cases), while **Critical - Safety** cases suffer the lowest keyword-rule agreement (**73.1%**) and highest SLA breach rate (**48.7%**).
- **Device-Level Hotspots:** **NeuroPulse Implant** generates the highest rework cost (**$142,461.37**), **RespiraVent 500** shows the highest keyword-rule mismatch rate (**25.0%**), and **CardioMonitor Pro X** records the steepest SLA breach rate (**52.2%**).
- **Asymmetric Cost of Under-Triage:** Although **Under-Triaged** cases represent only **11.0%** of volume (66 cases), they average **$1,754.49** in rework per case—nearly **3x** the **$601.89** average rework of **Over-Triaged** cases—and hit a **47.0%** SLA breach rate. High-stakes under-triage (`Critical - Safety` or `High - Malfunction` routed as `Low` or `Medium`) accounts for **44 cases** and **$100,911.88** in rework.

## Operational Recommendation
Replace static keyword rules on high-risk safety and malfunction queues with a cost-sensitive escalation workflow (e.g., confidence thresholds + LLM-as-Judge review) prioritized to catch false negatives before SLA windows expire.

## Tools & Methods
- **SQL (SQLite / DB Browser):** Common Table Expressions (`WITH`), `CASE` severity ranking, conditional aggregations, and error-asymmetry modeling.
