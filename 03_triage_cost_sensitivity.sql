-- Q4 (Project #2): Cost-Sensitive Triage Bucket Comparison
WITH ranked_cases AS (
    SELECT
        case_id,
        true_severity,
        keyword_rule_prediction,
        sla_breached,
        resolution_hours,
        rework_cost_usd,
        CASE true_severity
            WHEN 'Low - Inquiry' THEN 1
            WHEN 'Medium - Usability' THEN 2
            WHEN 'High - Malfunction' THEN 3
            WHEN 'Critical - Safety' THEN 4
        END AS true_rank,
        CASE keyword_rule_prediction
            WHEN 'Low - Inquiry' THEN 1
            WHEN 'Medium - Usability' THEN 2
            WHEN 'High - Malfunction' THEN 3
            WHEN 'Critical - Safety' THEN 4
        END AS pred_rank
    FROM ops_complaint_triage
),
bucketed AS (
    SELECT
        *,
        CASE
            WHEN true_rank > pred_rank THEN 'Under-Triaged (Risky)'
            WHEN true_rank < pred_rank THEN 'Over-Triaged (Noisy)'
            ELSE 'Exact Match'
        END AS triage_bucket
    FROM ranked_cases
)
SELECT
    triage_bucket,
    COUNT(*) AS total_cases,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM ops_complaint_triage), 1) AS pct_of_cases,
    ROUND(100.0 * SUM(sla_breached) / COUNT(*), 1) AS breach_rate_pct,
    ROUND(AVG(resolution_hours), 1) AS avg_resolution_hrs,
    ROUND(SUM(rework_cost_usd), 2) AS total_rework_usd,
    ROUND(AVG(rework_cost_usd), 2) AS avg_rework_per_case
FROM bucketed
GROUP BY triage_bucket
ORDER BY total_rework_usd DESC;